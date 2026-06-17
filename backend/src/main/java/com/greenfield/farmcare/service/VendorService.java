package com.greenfield.farmcare.service;
import com.greenfield.farmcare.exception.ResourceNotFoundException;
import com.greenfield.farmcare.model.Vendor;
import com.greenfield.farmcare.repository.VendorRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import java.util.List;
@Service @RequiredArgsConstructor
public class VendorService {
    private final VendorRepository repository;
    public Vendor create(Vendor entity) { return repository.save(entity); }
    public Vendor getById(String id) { return repository.findById(id).orElseThrow(() -> new ResourceNotFoundException("Vendor", "id", id)); }
    public List<Vendor> getAll() { return repository.findAll(); }
    public Vendor update(String id, Vendor patch) {
        var existing = getById(id);
        return repository.save(patch);
    }
    public void delete(String id) { repository.delete(getById(id)); }
}
