package com.greenfield.farmcare.service;
import com.greenfield.farmcare.exception.ResourceNotFoundException;
import com.greenfield.farmcare.model.Farm;
import com.greenfield.farmcare.model.FarmStatus;
import com.greenfield.farmcare.repository.FarmRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import java.util.List;
@Service @RequiredArgsConstructor
public class FarmService {
    private final FarmRepository farmRepository;
    private final UserService userService;
    public Farm create(Farm farm) { return farmRepository.save(farm); }
    public Farm getById(String id) { return farmRepository.findById(id).orElseThrow(() -> new ResourceNotFoundException("Farm","id",id)); }
    public List<Farm> getAll() { return farmRepository.findAll(); }
    public List<Farm> getMyFarms() { return farmRepository.findByCustomerId(userService.getCurrentUser().getId()); }
    public Farm update(String id, Farm patch) { patch.setId(id); return farmRepository.save(patch); }
    public Farm updateStatus(String id, FarmStatus status) { var f = getById(id); f.setStatus(status); return farmRepository.save(f); }
    public boolean canAccessFarm(String farmId) {
        if (userService.isAdmin()) return true;
        return getById(farmId).getCustomerId().equals(userService.getCurrentUser().getId());
    }
}
