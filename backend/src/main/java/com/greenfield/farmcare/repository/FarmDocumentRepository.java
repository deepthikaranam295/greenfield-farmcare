package com.greenfield.farmcare.repository;
import com.greenfield.farmcare.model.*;
import org.springframework.data.mongodb.repository.MongoRepository;
import java.util.List; import java.util.Optional;
public interface FarmDocumentRepository extends MongoRepository<FarmDocument, String> {
    List<FarmDocument> findByFarmId(String farmId);
}
