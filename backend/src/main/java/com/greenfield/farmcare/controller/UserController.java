package com.greenfield.farmcare.controller;
import com.greenfield.farmcare.dto.ApiResponse;
import com.greenfield.farmcare.model.User;
import com.greenfield.farmcare.service.UserService;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import lombok.RequiredArgsConstructor;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;
import java.util.List; import java.util.Map;
@RestController @RequestMapping("/api/v1/users") @RequiredArgsConstructor @SecurityRequirement(name="bearerAuth")
public class UserController {
    private final UserService userService;
    @PostMapping @PreAuthorize("hasAnyRole('SUPER_ADMIN','ADMIN')")
    public ApiResponse<User> create(@RequestBody User user, @RequestParam(defaultValue="ChangeMe123!") String password) {
        return ApiResponse.success(userService.create(user, password));
    }
    @GetMapping @PreAuthorize("hasAnyRole('SUPER_ADMIN','ADMIN')")
    public ApiResponse<List<User>> all() { return ApiResponse.success(userService.getAll()); }
    @GetMapping("/{id}") @PreAuthorize("hasAnyRole('SUPER_ADMIN','ADMIN') or @userService.isCurrentUserOrAdmin(#id)")
    public ApiResponse<User> one(@PathVariable String id) { return ApiResponse.success(userService.getById(id)); }
    @GetMapping("/me") public ApiResponse<User> me() { return ApiResponse.success(userService.getCurrentUser()); }
    @PutMapping("/{id}") @PreAuthorize("hasAnyRole('SUPER_ADMIN','ADMIN')")
    public ApiResponse<User> update(@PathVariable String id, @RequestBody User body) { return ApiResponse.success(userService.update(id, body)); }
    @DeleteMapping("/{id}") @PreAuthorize("hasRole('SUPER_ADMIN')")
    public ApiResponse<User> deactivate(@PathVariable String id) { return ApiResponse.success(userService.deactivate(id)); }
}
