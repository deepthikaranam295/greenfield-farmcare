package com.greenfield.farmcare.controller;
import com.greenfield.farmcare.dto.ApiResponse;
import com.greenfield.farmcare.model.Vendor;
import com.greenfield.farmcare.service.VendorService;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;
import java.util.List;
@RestController @RequestMapping("/api/v1/vendors") @RequiredArgsConstructor
@Tag(name="Vendor") @SecurityRequirement(name="bearerAuth")
public class VendorController {
    private final VendorService service;
    @PostMapping @PreAuthorize("hasAnyRole('SUPER_ADMIN','ADMIN')") @ResponseStatus(HttpStatus.CREATED)
    public ApiResponse<Vendor> create(@RequestBody Vendor body) { return ApiResponse.success(service.create(body)); }
    @GetMapping @PreAuthorize("hasAnyRole('SUPER_ADMIN','ADMIN')")
    public ApiResponse<List<Vendor>> all() { return ApiResponse.success(service.getAll()); }
    @GetMapping("/{id}") @PreAuthorize("hasAnyRole('SUPER_ADMIN','ADMIN')")
    public ApiResponse<Vendor> one(@PathVariable String id) { return ApiResponse.success(service.getById(id)); }
    @PutMapping("/{id}") @PreAuthorize("hasAnyRole('SUPER_ADMIN','ADMIN')")
    public ApiResponse<Vendor> update(@PathVariable String id, @RequestBody Vendor body) { return ApiResponse.success(service.update(id, body)); }
    @DeleteMapping("/{id}") @PreAuthorize("hasAnyRole('SUPER_ADMIN','ADMIN')")
    public ApiResponse<Void> delete(@PathVariable String id) { service.delete(id); return ApiResponse.success("Deleted", null); }
}
