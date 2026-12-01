package org.oplearn.project.configuration;

import com.google.auth.oauth2.GoogleCredentials;
import com.google.firebase.FirebaseApp;
import com.google.firebase.FirebaseOptions;
import com.google.firebase.messaging.FirebaseMessaging;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import java.io.ByteArrayInputStream;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;

/**
 * Khởi tạo Firebase Admin để gửi web push (FCM). Đọc service account từ
 * {@code firebase.credentials-json} hoặc {@code firebase.credentials-path}.
 *
 * <p>Nếu chưa cấu hình, trả về {@code null} để app vẫn chạy bình thường trên local
 * và các lời gọi push trong {@code WebPushService} tự động no-op.
 */
@Configuration
@Slf4j
public class FirebaseConfig {

  @Value("${firebase.credentials-json:}")
  private String credentialsJson;

  @Value("${firebase.credentials-path:}")
  private String credentialsPath;

  @Bean
  public FirebaseMessaging firebaseMessaging() {
    GoogleCredentials credentials = loadCredentials();
    if (credentials == null) {
      log.warn("(fcm) Firebase credentials chưa cấu hình -> web push DISABLED "
          + "(set FIREBASE_CREDENTIALS_JSON hoặc FIREBASE_CREDENTIALS_PATH để bật).");
      return null;
    }

    try {
      FirebaseOptions options = FirebaseOptions.builder()
          .setCredentials(credentials)
          .build();

      FirebaseApp app = FirebaseApp.getApps().isEmpty()
          ? FirebaseApp.initializeApp(options)
          : FirebaseApp.getInstance();

      log.info("(fcm) Firebase Admin đã khởi tạo -> web push ENABLED.");
      return FirebaseMessaging.getInstance(app);
    } catch (Exception e) {
      log.error("(fcm) Khởi tạo Firebase thất bại -> web push DISABLED: {}", e.getMessage());
      return null;
    }
  }

  private GoogleCredentials loadCredentials() {
    try {
      if (credentialsJson != null && !credentialsJson.isBlank()) {
        try (InputStream in = new ByteArrayInputStream(credentialsJson.getBytes(StandardCharsets.UTF_8))) {
          return GoogleCredentials.fromStream(in);
        }
      }
      if (credentialsPath != null && !credentialsPath.isBlank()) {
        try (InputStream in = Files.newInputStream(Path.of(credentialsPath))) {
          return GoogleCredentials.fromStream(in);
        }
      }
    } catch (Exception e) {
      log.error("(fcm) Đọc service account thất bại: {}", e.getMessage());
    }
    return null;
  }
}
