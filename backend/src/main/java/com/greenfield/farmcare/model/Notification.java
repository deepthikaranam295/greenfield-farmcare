package com.greenfield.farmcare.model;
import lombok.*;
import org.springframework.data.annotation.*;
import org.springframework.data.mongodb.core.index.Indexed;
import org.springframework.data.mongodb.core.mapping.Document;
import java.time.Instant;
@Data @Builder @NoArgsConstructor @AllArgsConstructor
@Document(collection = "notifications")
public class Notification {
    @Id private String id;
    @Indexed private String recipientId;
    private NotificationChannel channel;
    private MessageType messageType;
    private String messageBody;
    @Builder.Default private NotificationStatus status = NotificationStatus.SENT;
    private Instant sentAt;
    private String errorMessage;
    @CreatedDate private Instant createdAt;
}
