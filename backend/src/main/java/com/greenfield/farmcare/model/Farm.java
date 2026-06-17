package com.greenfield.farmcare.model;
import lombok.*;
import org.springframework.data.annotation.*;
import org.springframework.data.mongodb.core.index.Indexed;
import org.springframework.data.mongodb.core.mapping.Document;
import java.time.Instant;
@Data @Builder @NoArgsConstructor @AllArgsConstructor
@Document(collection = "farms")
public class Farm {
    @Id private String id;
    @Indexed private String customerId;
    @Indexed private String name;
    private String village, mandal;
    @Builder.Default private String district = "Anantapur";
    private Double sizeAcres, gpsLat, gpsLng;
    @Indexed @Builder.Default private FarmStatus status = FarmStatus.SETUP;
    @Builder.Default private SubscriptionPlan subscriptionPlan = SubscriptionPlan.NONE;
    @CreatedDate private Instant createdAt;
    @LastModifiedDate private Instant updatedAt;
}
