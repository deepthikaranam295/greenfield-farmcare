package com.greenfield.farmcare.service;
import com.greenfield.farmcare.exception.ResourceNotFoundException;
import com.greenfield.farmcare.model.FarmServiceRecord;
import com.greenfield.farmcare.repository.FarmServiceRecordRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import java.util.List;
@Service @RequiredArgsConstructor
public class FarmServiceRecordService {
    private final FarmServiceRecordRepository repository;
    public FarmServiceRecord create(FarmServiceRecord entity) { return repository.save(entity); }
    public FarmServiceRecord getById(String id) { return repository.findById(id).orElseThrow(() -> new ResourceNotFoundException("FarmServiceRecord", "id", id)); }
    public List<FarmServiceRecord> getAll() { return repository.findAll(); }
    public FarmServiceRecord update(String id, FarmServiceRecord patch) {
        var existing = getById(id);
        return repository.save(patch);
    }
    public void delete(String id) { repository.delete(getById(id)); }
}
