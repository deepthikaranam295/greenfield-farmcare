package com.greenfield.farmcare.service;
import com.greenfield.farmcare.exception.ResourceNotFoundException;
import com.greenfield.farmcare.model.FarmCamera;
import com.greenfield.farmcare.repository.FarmCameraRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;
import java.util.List;
@Service @RequiredArgsConstructor
public class FarmCameraService {
    private final FarmCameraRepository repository;
    private final FileStorageService fileStorage;
    private final FarmService farmService;

    public FarmCamera add(FarmCamera camera) { return repository.save(camera); }
    public List<FarmCamera> byFarm(String farmId) { return repository.findByFarmIdAndIsActiveTrue(farmId); }
    public FarmCamera getById(String id) { return repository.findById(id).orElseThrow(() -> new ResourceNotFoundException("FarmCamera","id",id)); }
    public FarmCamera update(String id, FarmCamera patch) { patch.setId(id); return repository.save(patch); }
    public void deactivate(String id) { var c = getById(id); c.setActive(false); repository.save(c); }
    public FarmCamera updateSnapshot(String id, MultipartFile file) {
        var cam = getById(id);
        cam.setLastSnapshot(fileStorage.upload(file, fileStorage.cameraSnapshotFolder(cam.getFarmId())));
        return repository.save(cam);
    }
    public boolean canAccessFarm(String farmId) { return farmService.canAccessFarm(farmId); }
}
