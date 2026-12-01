package org.oplearn.project.repository;

import org.oplearn.project.entity.PushSubscription;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

public interface PushSubscriptionRepository extends JpaRepository<PushSubscription, Long> {

  Optional<PushSubscription> findByToken(String token);

  List<PushSubscription> findAllByUserIdAndIsDeletedFalse(Long userId);

  List<PushSubscription> findAllByIsDeletedFalse();

  @Modifying
  @Transactional
  @Query("DELETE FROM PushSubscription p WHERE p.token = :token")
  void deleteByToken(@Param("token") String token);
}
