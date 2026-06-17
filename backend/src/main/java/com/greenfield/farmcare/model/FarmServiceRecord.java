package com.greenfield.farmcare.model;
import lombok.*;
import org.springframework.data.annotation.*;
import org.springframework.data.mongodb.core.index.Indexed;
import org.springframework.data.mongodb.core.mapping.Document;
import java.time.*;
import java.time.Instant;
@Data @Builder @NoArgsConstructor @AllArgsConstructor
@Document(collection = "farmServices")
public class FarmServiceRecord {
    @Id private String id;
    @Indexed private String farmId;
    private String serviceTemplateId, vendorId;
    @Builder.Default private ServiceStatus status = ServiceStatus.SCHEDULED;
    private LocalDate scheduledDate, completedDate;
    private String notes;
    private Double cost;
    @CreatedDate private Instant createdAt;
    @LastModifiedDate private Instant updatedAt;
}
