package com.greenfield.farmcare.model;
import lombok.*;
import org.springframework.data.annotation.*;
import org.springframework.data.mongodb.core.index.Indexed;
import org.springframework.data.mongodb.core.mapping.Document;
import java.time.*;
import java.util.ArrayList; import java.util.List;
@Data @Builder @NoArgsConstructor @AllArgsConstructor
@Document(collection = "farmUpdates")
public class FarmUpdate {
    @Id private String id;
    @Indexed private String farmId, submittedBy;
    private LocalDate visitDate;
    private LocalTime arrivalTime, departureTime;
    private String workDone, issuesFound;
    @Builder.Default private FarmUpdateStatus status = FarmUpdateStatus.IN_PROGRESS;
    @Builder.Default private boolean nextVisitNeeded = false;
    @Builder.Default private List<String> photoUrls = new ArrayList<>();
    @CreatedDate private Instant createdAt;
    @LastModifiedDate private Instant updatedAt;
}
