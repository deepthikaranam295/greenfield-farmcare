package com.greenfield.farmcare.service;
import com.greenfield.farmcare.exception.ResourceNotFoundException;
import com.greenfield.farmcare.model.FarmExpense;
import com.greenfield.farmcare.repository.FarmExpenseRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import java.util.List;
@Service @RequiredArgsConstructor
public class FarmExpenseService {
    private final FarmExpenseRepository repository;
    public FarmExpense create(FarmExpense entity) { return repository.save(entity); }
    public FarmExpense getById(String id) { return repository.findById(id).orElseThrow(() -> new ResourceNotFoundException("FarmExpense", "id", id)); }
    public List<FarmExpense> getAll() { return repository.findAll(); }
    public FarmExpense update(String id, FarmExpense patch) {
        var existing = getById(id);
        return repository.save(patch);
    }
    public void delete(String id) { repository.delete(getById(id)); }
}
