package com.greenfield.farmcare.config;
import org.springframework.boot.context.properties.EnableConfigurationProperties;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.client.RestTemplate;
@Configuration @EnableConfigurationProperties(KeycloakProperties.class)
public class AppConfig {
    @Bean RestTemplate restTemplate() { return new RestTemplate(); }
}
