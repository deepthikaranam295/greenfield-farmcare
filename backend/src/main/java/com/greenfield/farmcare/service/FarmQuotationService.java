package com.greenfield.farmcare.service;
import com.greenfield.farmcare.exception.ResourceNotFoundException;
import com.greenfield.farmcare.model.FarmQuotation;
import com.greenfield.farmcare.repository.FarmQuotationRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import java.util.List;
@Service @RequiredArgsConstructor
public class FarmQuotationService {
    private final FarmQuotationRepository repository;
    public FarmQuotation create(FarmQuotation entity) { return repository.save(entity); }
    public FarmQuotation getById(String id) { return repository.findById(id).orElseThrow(() -> new ResourceNotFoundException("FarmQuotation", "id", id)); }
    public List<FarmQuotation> getAll() { return repository.findAll(); }
    public FarmQuotation update(String id, FarmQuotation patch) {
        var existing = getById(id);
        return repository.save(patch);
    }
    public void delete(String id) { repository.delete(getById(id)); }
}
