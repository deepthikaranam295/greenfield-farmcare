package com.greenfield.farmcare.model;
import lombok.*;
import org.springframework.data.annotation.*;
import org.springframework.data.mongodb.core.index.Indexed;
import org.springframework.data.mongodb.core.mapping.Document;
import java.time.*;
import java.time.Instant;
@Data @Builder @NoArgsConstructor @AllArgsConstructor
@Document(collection = "farmQuotations")
public class FarmQuotation {
    @Id private String id;
    @Indexed private String farmId;
    private String vendorId, title, description, documentUrl, createdBy;
    private Double amount;
    @Builder.Default private QuotationStatus status = QuotationStatus.DRAFT;
    private LocalDate validUntil;
    @CreatedDate private Instant createdAt;
    @LastModifiedDate private Instant updatedAt;
}
