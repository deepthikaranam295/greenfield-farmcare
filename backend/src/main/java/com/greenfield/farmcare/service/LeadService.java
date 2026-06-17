package com.greenfield.farmcare.service;
import com.greenfield.farmcare.exception.ResourceNotFoundException;
import com.greenfield.farmcare.model.Lead;
import com.greenfield.farmcare.repository.LeadRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import java.util.List;
@Service @RequiredArgsConstructor
public class LeadService {
    private final LeadRepository repository;
    public Lead create(Lead entity) { return repository.save(entity); }
    public Lead getById(String id) { return repository.findById(id).orElseThrow(() -> new ResourceNotFoundException("Lead", "id", id)); }
    public List<Lead> getAll() { return repository.findAll(); }
    public Lead update(String id, Lead patch) {
        var existing = getById(id);
        return repository.save(patch);
    }
    public void delete(String id) { repository.delete(getById(id)); }
}
