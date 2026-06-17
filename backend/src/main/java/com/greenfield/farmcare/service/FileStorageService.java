package com.greenfield.farmcare.service;
import com.greenfield.farmcare.exception.FileStorageException;
import com.greenfield.farmcare.model.DocumentType;
import io.minio.*;
import io.minio.http.Method;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.*;

@Service @RequiredArgsConstructor
public class FileStorageService {
    private final MinioClient minioClient;
    @Value("${minio.bucket.name}") private String bucket;
    @Value("${minio.bucket.public-url:}") private String publicUrl;
    private static final long MAX = 50 * 1024 * 1024;

    public String upload(MultipartFile file, String folder) {
        validate(file);
        String object = folder + "/" + UUID.randomUUID() + ext(file.getOriginalFilename());
        try {
            minioClient.putObject(PutObjectArgs.builder().bucket(bucket).object(object)
                .stream(file.getInputStream(), file.getSize(), -1).contentType(file.getContentType()).build());
            return url(object);
        } catch (Exception e) { throw new FileStorageException("Upload failed", e); }
    }

    public String farmPhotosFolder(String farmId) {
        return "farm-photos/" + farmId + "/" + LocalDate.now().format(DateTimeFormatter.ofPattern("yyyy/MM/dd"));
    }

    public String farmDocumentsFolder(String farmId, DocumentType type) {
        return "farm-documents/" + farmId + "/" + type.name().toLowerCase();
    }

    public String cameraSnapshotFolder(String farmId) { return "farm-cameras/" + farmId; }

    private void validate(MultipartFile f) {
        if (f == null || f.isEmpty()) throw new FileStorageException("Empty file");
        if (f.getSize() > MAX) throw new FileStorageException("Max 50MB");
    }

    private String ext(String name) {
        return name != null && name.contains(".") ? name.substring(name.lastIndexOf('.')) : "";
    }

    private String url(String object) throws Exception {
        if (publicUrl != null && !publicUrl.isBlank()) return publicUrl + "/" + object;
        return minioClient.getPresignedObjectUrl(GetPresignedObjectUrlArgs.builder()
            .method(Method.GET).bucket(bucket).object(object).expiry(604800).build());
    }
}
