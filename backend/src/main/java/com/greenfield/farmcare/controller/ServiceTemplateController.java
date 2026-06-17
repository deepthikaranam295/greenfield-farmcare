package com.greenfield.farmcare.controller;
import com.greenfield.farmcare.dto.ApiResponse;
import com.greenfield.farmcare.model.ServiceTemplate;
import com.greenfield.farmcare.service.ServiceTemplateService;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;
import java.util.List;
@RestController @RequestMapping("/api/v1/service-templates") @RequiredArgsConstructor
@Tag(name="ServiceTemplate") @SecurityRequirement(name="bearerAuth")
public class ServiceTemplateController {
    private final ServiceTemplateService service;
    @PostMapping @PreAuthorize("hasAnyRole('SUPER_ADMIN','ADMIN')") @ResponseStatus(HttpStatus.CREATED)
    public ApiResponse<ServiceTemplate> create(@RequestBody ServiceTemplate body) { return ApiResponse.success(service.create(body)); }
    @GetMapping @PreAuthorize("hasAnyRole('SUPER_ADMIN','ADMIN')")
    public ApiResponse<List<ServiceTemplate>> all() { return ApiResponse.success(service.getAll()); }
    @GetMapping("/{id}") @PreAuthorize("hasAnyRole('SUPER_ADMIN','ADMIN')")
    public ApiResponse<ServiceTemplate> one(@PathVariable String id) { return ApiResponse.success(service.getById(id)); }
    @PutMapping("/{id}") @PreAuthorize("hasAnyRole('SUPER_ADMIN','ADMIN')")
    public ApiResponse<ServiceTemplate> update(@PathVariable String id, @RequestBody ServiceTemplate body) { return ApiResponse.success(service.update(id, body)); }
    @DeleteMapping("/{id}") @PreAuthorize("hasAnyRole('SUPER_ADMIN','ADMIN')")
    public ApiResponse<Void> delete(@PathVariable String id) { service.delete(id); return ApiResponse.success("Deleted", null); }
}
