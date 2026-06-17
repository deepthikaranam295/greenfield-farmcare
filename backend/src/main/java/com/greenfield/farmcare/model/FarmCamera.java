package com.greenfield.farmcare.model;
import lombok.*;
import org.springframework.data.annotation.*;
import org.springframework.data.mongodb.core.index.Indexed;
import org.springframework.data.mongodb.core.mapping.Document;
import java.time.Instant;
/** Stores metadata + HLS URL only. NO CCTV recordings. */
@Data @Builder @NoArgsConstructor @AllArgsConstructor
@Document(collection = "farmCameras")
public class FarmCamera {
    @Id private String id;
    @Indexed private String farmId;
    private String cameraName, location, rtspUrl, hlsStreamUrl;
    @Builder.Default private boolean isActive = true;
    private String lastSnapshot;
    @CreatedDate private Instant createdAt;
    @LastModifiedDate private Instant updatedAt;
}
