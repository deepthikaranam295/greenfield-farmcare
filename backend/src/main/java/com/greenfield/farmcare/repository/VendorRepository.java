package com.greenfield.farmcare.repository;
import com.greenfield.farmcare.model.*;
import org.springframework.data.mongodb.repository.MongoRepository;
import java.util.List; import java.util.Optional;
public interface VendorRepository extends MongoRepository<Vendor, String> {
    List<Vendor> findByIsActiveTrue();
    List<Vendor> findByCategory(VendorCategory category);
}
