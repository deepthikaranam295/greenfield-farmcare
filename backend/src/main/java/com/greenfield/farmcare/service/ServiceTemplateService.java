package com.greenfield.farmcare.service;
import com.greenfield.farmcare.exception.ResourceNotFoundException;
import com.greenfield.farmcare.model.ServiceTemplate;
import com.greenfield.farmcare.repository.ServiceTemplateRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import java.util.List;
@Service @RequiredArgsConstructor
public class ServiceTemplateService {
    private final ServiceTemplateRepository repository;
    public ServiceTemplate create(ServiceTemplate entity) { return repository.save(entity); }
    public ServiceTemplate getById(String id) { return repository.findById(id).orElseThrow(() -> new ResourceNotFoundException("ServiceTemplate", "id", id)); }
    public List<ServiceTemplate> getAll() { return repository.findAll(); }
    public ServiceTemplate update(String id, ServiceTemplate patch) {
        var existing = getById(id);
        return repository.save(patch);
    }
    public void delete(String id) { repository.delete(getById(id)); }
}
