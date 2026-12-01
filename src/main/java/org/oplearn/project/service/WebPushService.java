package org.oplearn.project.service;

import org.oplearn.project.dto.response.NotificationResponse;

public interface WebPushService {

  void registerToken(Long userId, String token, String platform, String userAgent);

  void removeToken(Long userId, String token);

  void sendToUser(Long userId, NotificationResponse notification);

  void sendToUser(Long userId, String title, String body, String link, String type, String referenceId);

  void broadcast(NotificationResponse notification);
}
