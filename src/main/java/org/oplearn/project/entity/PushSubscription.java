package org.oplearn.project.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import org.oplearn.project.entity.base.BaseEntity;

@Entity
@Table(name = "push_subscriptions")
@Getter
@Setter
@Builder
@AllArgsConstructor
@NoArgsConstructor
public class PushSubscription extends BaseEntity {

  @Column(name = "user_id", nullable = false)
  private Long userId;

  @Column(name = "token", length = 512, nullable = false, unique = true)
  private String token;

  @Column(name = "platform", length = 30, nullable = false)
  @Builder.Default
  private String platform = "WEB";

  @Column(name = "user_agent", length = 512)
  private String userAgent;
}
