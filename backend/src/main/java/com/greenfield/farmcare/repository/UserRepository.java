package com.greenfield.farmcare.repository;
import com.greenfield.farmcare.model.*;
import org.springframework.data.mongodb.repository.MongoRepository;
import java.util.List; import java.util.Optional;
public interface UserRepository extends MongoRepository<User, String> {
    Optional<User> findByEmail(String email);
    Optional<User> findByKeycloakId(String keycloakId);
    List<User> findByRole(Role role);
    List<User> findByIsActiveTrue();
    Optional<User> findByIdAndIsActiveTrue(String id);
    boolean existsByEmail(String email);
    boolean existsByKeycloakId(String keycloakId);
}
