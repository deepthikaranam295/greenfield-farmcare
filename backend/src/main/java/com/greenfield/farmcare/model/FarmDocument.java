package com.greenfield.farmcare.model;
import lombok.*;
import org.springframework.data.annotation.*;
import org.springframework.data.mongodb.core.index.Indexed;
import org.springframework.data.mongodb.core.mapping.Document;
import java.time.Instant;
@Data @Builder @NoArgsConstructor @AllArgsConstructor
@Document(collection = "farmDocuments")
public class FarmDocument {
    @Id private String id;
    @Indexed private String farmId;
    private DocumentType documentType;
    private String title, fileUrl, fileName, contentType, uploadedBy;
    private Long fileSize;
    @CreatedDate private Instant createdAt;
}
