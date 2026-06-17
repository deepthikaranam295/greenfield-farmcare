package com.greenfield.farmcare.repository;
import com.greenfield.farmcare.model.*;
import org.springframework.data.mongodb.repository.MongoRepository;
import java.util.List; import java.util.Optional;
public interface LeadRepository extends MongoRepository<Lead, String> {
    List<Lead> findByStatus(LeadStatus status);
    List<Lead> findByAssignedTo(String assignedTo);
}
