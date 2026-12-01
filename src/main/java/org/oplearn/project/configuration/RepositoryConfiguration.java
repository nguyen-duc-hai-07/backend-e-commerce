package org.oplearn.project.configuration;

import org.springframework.context.annotation.Configuration;
import org.springframework.data.jpa.repository.config.EnableJpaRepositories;
import org.springframework.data.redis.repository.configuration.EnableRedisRepositories;

@Configuration
@EnableJpaRepositories(basePackages = "org.oplearn.project.repository")
@EnableRedisRepositories(basePackages = "org.oplearn.project.repository.redis")
public class RepositoryConfiguration {
}
