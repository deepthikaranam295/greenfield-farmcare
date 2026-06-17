package com.greenfield.farmcare.model;
import lombok.*;
import org.springframework.data.annotation.*;
import org.springframework.data.mongodb.core.mapping.Document;
import java.time.Instant;
@Data @Builder @NoArgsConstructor @AllArgsConstructor
@Document(collection = "serviceTemplates")
public class ServiceTemplate {
    @Id private String id;
    private String name, description, category;
    private Double defaultPrice;
    @Builder.Default private boolean isActive = true;
    @CreatedDate private Instant createdAt;
    @LastModifiedDate private Instant updatedAt;
}
