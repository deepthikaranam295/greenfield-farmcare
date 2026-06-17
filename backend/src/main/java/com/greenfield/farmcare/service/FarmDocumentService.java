package com.greenfield.farmcare.service;
import com.greenfield.farmcare.exception.ResourceNotFoundException;
import com.greenfield.farmcare.model.DocumentType;
import com.greenfield.farmcare.model.FarmDocument;
import com.greenfield.farmcare.repository.FarmDocumentRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;
import java.util.List;
@Service @RequiredArgsConstructor
public class FarmDocumentService {
    private final FarmDocumentRepository repository;
    private final FileStorageService fileStorage;
    public FarmDocument upload(String farmId, DocumentType type, String title, String uploadedBy, MultipartFile file) {
        String url = fileStorage.upload(file, fileStorage.farmDocumentsFolder(farmId, type));
        var doc = FarmDocument.builder().farmId(farmId).documentType(type).title(title)
            .fileUrl(url).fileName(file.getOriginalFilename()).contentType(file.getContentType())
            .fileSize(file.getSize()).uploadedBy(uploadedBy).build();
        return repository.save(doc);
    }
    public List<FarmDocument> byFarm(String farmId) { return repository.findByFarmId(farmId); }
    public FarmDocument getById(String id) { return repository.findById(id).orElseThrow(() -> new ResourceNotFoundException("FarmDocument","id",id)); }
}
