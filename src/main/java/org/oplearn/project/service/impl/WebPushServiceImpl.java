package org.oplearn.project.service.impl;

import com.google.firebase.messaging.BatchResponse;
import com.google.firebase.messaging.FirebaseMessaging;
import com.google.firebase.messaging.MessagingErrorCode;
import com.google.firebase.messaging.MulticastMessage;
import com.google.firebase.messaging.SendResponse;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.oplearn.project.dto.response.NotificationResponse;
import org.oplearn.project.entity.PushSubscription;
import org.oplearn.project.enums.NotificationType;
import org.oplearn.project.repository.PushSubscriptionRepository;
import org.oplearn.project.service.WebPushService;
import org.springframework.beans.factory.ObjectProvider;
import org.springframework.scheduling.annotation.Async;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Slf4j
@Service
@RequiredArgsConstructor
public class WebPushServiceImpl implements WebPushService {

  private static final int FCM_MULTICAST_BATCH_SIZE = 500;

  private final PushSubscriptionRepository repository;
  private final ObjectProvider<FirebaseMessaging> messagingProvider;

  @Override
  @Transactional
  public void registerToken(Long userId, String token, String platform, String userAgent) {
    if (userId == null || !StringUtils.hasText(token)) {
      return;
    }

    String cleanToken = token.trim();
    String resolvedPlatform = StringUtils.hasText(platform) ? platform.trim().toUpperCase() : "WEB";
    String cleanAgent = (userAgent != null && userAgent.length() > 512)
      ? userAgent.substring(0, 512)
      : userAgent;

    PushSubscription sub = repository.findByToken(cleanToken).orElse(null);
    if (sub == null) {
      sub = PushSubscription.builder()
        .userId(userId)
        .token(cleanToken)
        .platform(resolvedPlatform)
        .userAgent(cleanAgent)
        .build();
    } else {
      // Token đổi chủ (đăng nhập tài khoản khác trên cùng trình duyệt) -> cập nhật userId
      sub.setUserId(userId);
      sub.setPlatform(resolvedPlatform);
      sub.setUserAgent(cleanAgent);
      sub.setIsDeleted(Boolean.FALSE);
    }

    repository.save(sub);
    log.info("(fcm) registered token for userId={}, platform={}", userId, resolvedPlatform);
  }

  @Override
  @Transactional
  public void removeToken(Long userId, String token) {
    if (!StringUtils.hasText(token)) {
      return;
    }
    repository.findByToken(token.trim()).ifPresent(sub -> {
      if (userId == null || userId.equals(sub.getUserId())) {
        repository.delete(sub);
        log.info("(fcm) removed token for userId={}", sub.getUserId());
      }
    });
  }

  @Override
  @Async("pushTaskExecutor")
  public void sendToUser(Long userId, NotificationResponse notification) {
    if (userId == null || notification == null) {
      return;
    }
    Map<String, String> data = buildDataPayload(notification);
    deliverToTokens(loadUserTokens(userId), data);
  }

  @Override
  @Async("pushTaskExecutor")
  public void sendToUser(Long userId, String title, String body, String link, String type, String referenceId) {
    if (userId == null) {
      return;
    }
    Map<String, String> data = new HashMap<>();
    data.put("title", StringUtils.hasText(title) ? title : "Thông báo mới");
    data.put("body", body != null ? body : "");
    data.put("link", StringUtils.hasText(link) ? link : "/");
    if (StringUtils.hasText(type)) {
      data.put("type", type);
    }
    if (StringUtils.hasText(referenceId)) {
      data.put("referenceId", referenceId);
    }
    deliverToTokens(loadUserTokens(userId), data);
  }

  @Override
  @Async("pushTaskExecutor")
  public void broadcast(NotificationResponse notification) {
    if (notification == null) {
      return;
    }
    List<String> allTokens = repository.findAllByIsDeletedFalse().stream()
      .map(PushSubscription::getToken)
      .filter(StringUtils::hasText)
      .distinct()
      .toList();
    deliverToTokens(allTokens, buildDataPayload(notification));
  }

  private List<String> loadUserTokens(Long userId) {
    return repository.findAllByUserIdAndIsDeletedFalse(userId).stream()
      .map(PushSubscription::getToken)
      .filter(StringUtils::hasText)
      .distinct()
      .toList();
  }

  /**
   * Gửi DATA-ONLY payload để Frontend Service Worker chủ động gọi showNotification()
   * khi tab không ở tiền cảnh, tránh trùng lặp popup khi user đang xem web.
   */
  private void deliverToTokens(List<String> tokens, Map<String, String> data) {
    FirebaseMessaging messaging = messagingProvider.getIfAvailable();
    if (messaging == null) {
      log.warn("(fcm) Skip push: FirebaseMessaging is null (verify FIREBASE_CREDENTIALS_PATH / FIREBASE_CREDENTIALS_JSON)");
      return;
    }
    if (tokens.isEmpty() || data.isEmpty()) {
      log.info("(fcm) Skip push: tokensCount={}, hasData={}", tokens.size(), !data.isEmpty());
      return;
    }

    for (int i = 0; i < tokens.size(); i += FCM_MULTICAST_BATCH_SIZE) {
      List<String> batch = tokens.subList(i, Math.min(i + FCM_MULTICAST_BATCH_SIZE, tokens.size()));
      MulticastMessage message = MulticastMessage.builder()
        .putAllData(data)
        .addAllTokens(batch)
        .build();

      try {
        BatchResponse response = messaging.sendEachForMulticast(message);
        log.info("(fcm) Multicast sent: success={}, failure={}, total={}",
          response.getSuccessCount(), response.getFailureCount(), batch.size());
        pruneDeadTokens(response, batch);
      } catch (Exception e) {
        log.warn("(fcm) multicast send failed for {} tokens: {}", batch.size(), e.getMessage());
      }
    }
  }

  private void pruneDeadTokens(BatchResponse response, List<String> batchTokens) {
    if (response == null) {
      return;
    }
    List<SendResponse> responses = response.getResponses();
    for (int i = 0; i < responses.size(); i++) {
      SendResponse res = responses.get(i);
      if (res.isSuccessful() || res.getException() == null) {
        continue;
      }
      MessagingErrorCode code = res.getException().getMessagingErrorCode();
      log.warn("(fcm) Token send error: code={}, message={}", code, res.getException().getMessage());
      if (code == MessagingErrorCode.UNREGISTERED || code == MessagingErrorCode.INVALID_ARGUMENT) {
        String deadToken = batchTokens.get(i);
        try {
          repository.deleteByToken(deadToken);
          log.info("(fcm) pruned dead token ({})", code);
        } catch (Exception ignored) {
          // Best-effort cleanup
        }
      }
    }
  }

  private Map<String, String> buildDataPayload(NotificationResponse n) {
    Map<String, String> data = new HashMap<>();
    data.put("title", StringUtils.hasText(n.getTitle()) ? n.getTitle() : "Thông báo mới");
    data.put("body", n.getContent() != null ? n.getContent() : "");
    data.put("link", resolveLink(n));
    if (n.getType() != null) {
      data.put("type", n.getType().name());
    }
    if (n.getId() != null) {
      data.put("id", String.valueOf(n.getId()));
    }
    if (n.getReferenceId() != null) {
      data.put("referenceId", String.valueOf(n.getReferenceId()));
    }
    return data;
  }

  private String resolveLink(NotificationResponse n) {
    NotificationType type = n.getType();
    if (type == null) {
      return "/";
    }
    Long refId = n.getReferenceId();
    return switch (type) {
      case ORDER_STATUS_CHANGED -> refId != null ? "/orders/" + refId : "/orders";
      case RETURN_REQUEST_STATUS -> "/return-requests";
      case COMPLAINT_REPLY -> "/complaints";
      case REFUND_STATUS -> "/refunds";
      case VOUCHER_CREATE, PROMOTION -> "/vouchers";
      case REVIEW_REPLY -> refId != null ? "/products/" + refId : "/products";
      case SYSTEM -> "/notifications";
    };
  }
}
