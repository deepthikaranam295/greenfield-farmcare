package com.greenfield.farmcare.repository;
import com.greenfield.farmcare.model.*;
import org.springframework.data.mongodb.repository.MongoRepository;
import java.util.List; import java.util.Optional;
public interface FarmRepository extends MongoRepository<Farm, String> {
    List<Farm> findByCustomerId(String customerId);
    List<Farm> findByStatus(FarmStatus status);
}
