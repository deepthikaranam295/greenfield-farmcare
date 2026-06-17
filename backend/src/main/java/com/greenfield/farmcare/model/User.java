package com.greenfield.farmcare.model;
import lombok.*;
import org.springframework.data.annotation.*;
import org.springframework.data.mongodb.core.index.Indexed;
import org.springframework.data.mongodb.core.mapping.Document;
import java.time.Instant;
@Data @Builder @NoArgsConstructor @AllArgsConstructor
@Document(collection = "users")
public class User {
    @Id private String id;
    private String name;
    @Indexed(unique = true) private String email;
    private String phone;
    @Indexed(unique = true) private String keycloakId;
    @Indexed private Role role;
    @Builder.Default private boolean isActive = true;
    @CreatedDate private Instant createdAt;
    @LastModifiedDate private Instant updatedAt;
}
