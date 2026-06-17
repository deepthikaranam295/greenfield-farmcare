package com.greenfield.farmcare.repository;
import com.greenfield.farmcare.model.*;
import org.springframework.data.mongodb.repository.MongoRepository;
import java.util.List; import java.util.Optional;
public interface FarmCameraRepository extends MongoRepository<FarmCamera, String> {
    List<FarmCamera> findByFarmId(String farmId);
    List<FarmCamera> findByFarmIdAndIsActiveTrue(String farmId);
}
