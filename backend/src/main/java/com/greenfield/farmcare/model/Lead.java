package com.greenfield.farmcare.model;
import lombok.*;
import org.springframework.data.annotation.*;
import org.springframework.data.mongodb.core.index.Indexed;
import org.springframework.data.mongodb.core.mapping.Document;
import java.time.Instant;
@Data @Builder @NoArgsConstructor @AllArgsConstructor
@Document(collection = "leads")
public class Lead {
    @Id private String id;
    @Indexed private String name;
    private String phone, email, notes, assignedTo;
    private LeadSource source;
    @Builder.Default private LeadStatus status = LeadStatus.NEW;
    private SubscriptionPlan interestedPlan;
    @CreatedDate private Instant createdAt;
    @LastModifiedDate private Instant updatedAt;
}
