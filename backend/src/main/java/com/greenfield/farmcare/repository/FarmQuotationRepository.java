package com.greenfield.farmcare.repository;
import com.greenfield.farmcare.model.*;
import org.springframework.data.mongodb.repository.MongoRepository;
import java.util.List; import java.util.Optional;
public interface FarmQuotationRepository extends MongoRepository<FarmQuotation, String> {
    List<FarmQuotation> findByFarmId(String farmId);
}
