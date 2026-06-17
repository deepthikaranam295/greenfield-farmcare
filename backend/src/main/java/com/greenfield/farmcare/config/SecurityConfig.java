package com.greenfield.farmcare.config;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.core.convert.converter.Converter;
import org.springframework.security.config.annotation.method.configuration.EnableMethodSecurity;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.config.annotation.web.configurers.AbstractHttpConfigurer;
import org.springframework.security.config.http.SessionCreationPolicy;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.oauth2.jwt.Jwt;
import org.springframework.security.oauth2.jwt.JwtDecoder;
import org.springframework.security.oauth2.jwt.NimbusJwtDecoder;
import org.springframework.security.oauth2.server.resource.authentication.JwtAuthenticationConverter;
import org.springframework.security.web.SecurityFilterChain;
import java.util.*;
import java.util.stream.Collectors;
import java.util.stream.Stream;

@Configuration @EnableWebSecurity @EnableMethodSecurity
public class SecurityConfig {
    @Value("${spring.security.oauth2.resourceserver.jwt.jwk-set-uri:}")
    private String jwkSetUri;

    @Bean
    SecurityFilterChain filterChain(HttpSecurity http) throws Exception {
        http.csrf(AbstractHttpConfigurer::disable).cors(c -> c.configure(http))
            .sessionManagement(s -> s.sessionCreationPolicy(SessionCreationPolicy.STATELESS))
            .authorizeHttpRequests(a -> a.requestMatchers("/api/v1/health/**","/api/v1/public/**","/swagger-ui/**","/api-docs/**","/v3/api-docs/**").permitAll().anyRequest().authenticated())
            .oauth2ResourceServer(o -> o.jwt(j -> j.jwtAuthenticationConverter(converter())));
        return http.build();
    }

    @Bean JwtDecoder jwtDecoder() {
        if (jwkSetUri == null || jwkSetUri.isBlank()) return t -> { throw new IllegalStateException("Set KEYCLOAK_JWK_SET_URI"); };
        return NimbusJwtDecoder.withJwkSetUri(jwkSetUri).build();
    }

    JwtAuthenticationConverter converter() {
        var c = new JwtAuthenticationConverter();
        c.setJwtGrantedAuthoritiesConverter((Converter<Jwt, Collection<GrantedAuthority>>) jwt -> {
            var realm = extract((Map<String, Object>) jwt.getClaim("realm_access"));
            var resource = extractResource(jwt);
            var combined = Stream.concat(realm.stream(), resource.stream()).collect(Collectors.toList());
            return combined;
        });
        return c;
    }

    private Collection<GrantedAuthority> extract(Map<String, Object> access) {
        if (access == null || !access.containsKey("roles")) return List.of();
        @SuppressWarnings("unchecked") var roles = (List<String>) access.get("roles");
        return roles.stream().map(r -> new SimpleGrantedAuthority("ROLE_" + r.toUpperCase())).collect(Collectors.toList());
    }

    @SuppressWarnings("unchecked")
    private Collection<GrantedAuthority> extractResource(Jwt jwt) {
        var ra = jwt.getClaim("resource_access");
        if (ra == null) return List.of();
        return ((Map<String, Object>) ra).values().stream().filter(v -> v instanceof Map)
            .flatMap(v -> {
                Object roles = ((Map<?, ?>) v).get("roles");
                List<String> roleList = (roles instanceof List) ? (List<String>) roles : new ArrayList<>();
                return roleList.stream();
            })
            .map(r -> new SimpleGrantedAuthority("ROLE_" + r.toUpperCase())).collect(Collectors.toList());
    }
}
