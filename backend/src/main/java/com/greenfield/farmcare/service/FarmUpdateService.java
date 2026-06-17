package com.greenfield.farmcare.service;
import com.greenfield.farmcare.exception.ResourceNotFoundException;
import com.greenfield.farmcare.model.FarmUpdate;
import com.greenfield.farmcare.repository.FarmUpdateRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;
import java.util.ArrayList;
import java.util.List;
@Service @RequiredArgsConstructor
public class FarmUpdateService {
    private final FarmUpdateRepository repository;
    private final FileStorageService fileStorage;
    private final NotificationService notificationService;
    private final FarmService farmService;

    public FarmUpdate create(FarmUpdate update, List<MultipartFile> photos) {
        if (photos != null && !photos.isEmpty()) {
            String folder = fileStorage.farmPhotosFolder(update.getFarmId());
            List<String> urls = new ArrayList<>();
            for (MultipartFile f : photos) if (f != null && !f.isEmpty()) urls.add(fileStorage.upload(f, folder));
            update.setPhotoUrls(urls);
        }
        FarmUpdate saved = repository.save(update);
        notificationService.notifyFarmUpdateSubmitted(saved.getFarmId());
        return saved;
    }

    public FarmUpdate getById(String id) { return repository.findById(id).orElseThrow(() -> new ResourceNotFoundException("FarmUpdate","id",id)); }
    public List<FarmUpdate> byFarm(String farmId) { return repository.findByFarmId(farmId); }
    public boolean canAccess(String farmId) { return farmService.canAccessFarm(farmId); }
}
