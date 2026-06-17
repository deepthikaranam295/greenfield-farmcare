package com.greenfield.farmcare.service;
import com.greenfield.farmcare.exception.ResourceConflictException;
import com.greenfield.farmcare.exception.ResourceNotFoundException;
import com.greenfield.farmcare.model.Role;
import com.greenfield.farmcare.model.User;
import com.greenfield.farmcare.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.oauth2.jwt.Jwt;
import org.springframework.stereotype.Service;
import java.util.List;
@Service @RequiredArgsConstructor
public class UserService {
    private final UserRepository userRepository;
    private final KeycloakAdminService keycloakAdminService;

    public User create(User user, String tempPassword) {
        if (userRepository.existsByEmail(user.getEmail())) throw new ResourceConflictException("User","email",user.getEmail());
        String kcId = keycloakAdminService.createUser(user.getEmail(), user.getName(), tempPassword, user.getRole());
        user.setKeycloakId(kcId);
        user.setActive(true);
        return userRepository.save(user);
    }

    public User getById(String id) { return userRepository.findById(id).orElseThrow(() -> new ResourceNotFoundException("User","id",id)); }
    public List<User> getAll() { return userRepository.findAll(); }
    public User update(String id, User patch) { patch.setId(id); return userRepository.save(patch); }
    public User deactivate(String id) {
        User u = getById(id); u.setActive(false); keycloakAdminService.disableUser(u.getKeycloakId()); return userRepository.save(u);
    }

    public User getCurrentUser() {
        var auth = SecurityContextHolder.getContext().getAuthentication();
        if (auth != null && auth.getPrincipal() instanceof Jwt jwt) {
            return userRepository.findByKeycloakId(jwt.getSubject())
                .orElseThrow(() -> new ResourceNotFoundException("User","keycloakId",jwt.getSubject()));
        }
        throw new ResourceNotFoundException("Current user not found");
    }

    public boolean isCurrentUserOrAdmin(String userId) {
        try { return getCurrentUser().getId().equals(userId) || isAdmin(); } catch (Exception e) { return isAdmin(); }
    }

    public boolean isAdmin() {
        var auth = SecurityContextHolder.getContext().getAuthentication();
        if (auth == null) return false;
        return auth.getAuthorities().stream().anyMatch(a -> a.getAuthority().matches("ROLE_(SUPER_ADMIN|ADMIN)"));
    }
}
