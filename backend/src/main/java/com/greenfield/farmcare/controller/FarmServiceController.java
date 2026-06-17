package com.greenfield.farmcare.controller;
import com.greenfield.farmcare.dto.ApiResponse;
import com.greenfield.farmcare.model.FarmServiceRecord;
import com.greenfield.farmcare.service.FarmServiceRecordService;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;
import java.util.List;
@RestController @RequestMapping("/api/v1/farm-services") @RequiredArgsConstructor
@Tag(name="FarmServiceRecord") @SecurityRequirement(name="bearerAuth")
public class FarmServiceController {
    private final FarmServiceRecordService service;
    @PostMapping @PreAuthorize("hasAnyRole('SUPER_ADMIN','ADMIN')") @ResponseStatus(HttpStatus.CREATED)
    public ApiResponse<FarmServiceRecord> create(@RequestBody FarmServiceRecord body) { return ApiResponse.success(service.create(body)); }
    @GetMapping @PreAuthorize("hasAnyRole('SUPER_ADMIN','ADMIN','FIELD_STAFF','CUSTOMER')")
    public ApiResponse<List<FarmServiceRecord>> all() { return ApiResponse.success(service.getAll()); }
    @GetMapping("/{id}") @PreAuthorize("hasAnyRole('SUPER_ADMIN','ADMIN','FIELD_STAFF','CUSTOMER')")
    public ApiResponse<FarmServiceRecord> one(@PathVariable String id) { return ApiResponse.success(service.getById(id)); }
    @PutMapping("/{id}") @PreAuthorize("hasAnyRole('SUPER_ADMIN','ADMIN')")
    public ApiResponse<FarmServiceRecord> update(@PathVariable String id, @RequestBody FarmServiceRecord body) { return ApiResponse.success(service.update(id, body)); }
    @DeleteMapping("/{id}") @PreAuthorize("hasAnyRole('SUPER_ADMIN','ADMIN')")
    public ApiResponse<Void> delete(@PathVariable String id) { service.delete(id); return ApiResponse.success("Deleted", null); }
}
