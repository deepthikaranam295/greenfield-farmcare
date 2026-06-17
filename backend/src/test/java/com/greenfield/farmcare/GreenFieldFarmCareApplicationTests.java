package com.greenfield.farmcare;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.context.TestPropertySource;
@SpringBootTest
@TestPropertySource(properties = {
    "spring.data.mongodb.uri=mongodb://localhost:27017/test",
    "spring.security.oauth2.resourceserver.jwt.jwk-set-uri=",
    "keycloak.enabled=false"
})
class GreenFieldFarmCareApplicationTests {
    @Test void contextLoads() {}
}
