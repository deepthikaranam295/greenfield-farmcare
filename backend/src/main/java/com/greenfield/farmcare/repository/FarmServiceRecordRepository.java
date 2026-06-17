package com.greenfield.farmcare.repository;
import com.greenfield.farmcare.model.*;
import org.springframework.data.mongodb.repository.MongoRepository;
import java.util.List; import java.util.Optional;
public interface FarmServiceRecordRepository extends MongoRepository<FarmServiceRecord, String> {
    List<FarmServiceRecord> findByFarmId(String farmId);
}
