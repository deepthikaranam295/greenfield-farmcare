package com.greenfield.farmcare.controller;
import com.greenfield.farmcare.dto.ApiResponse;
import com.greenfield.farmcare.model.FarmCamera;
import com.greenfield.farmcare.service.FarmCameraService;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import lombok.RequiredArgsConstructor;
import org.springframework.http.MediaType;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import java.util.List;
@RestController @RequestMapping("/api/v1/cameras") @RequiredArgsConstructor @SecurityRequirement(name="bearerAuth")
public class FarmCameraController {
    private final FarmCameraService service;
    @PostMapping @PreAuthorize("hasAnyRole('SUPER_ADMIN','ADMIN')")
    public ApiResponse<FarmCamera> create(@RequestBody FarmCamera camera) { return ApiResponse.success(service.add(camera)); }
    @GetMapping("/farm/{farmId}")
    @PreAuthorize("hasAnyRole('SUPER_ADMIN','ADMIN') or @farmCameraService.canAccessFarm(#farmId)")
    public ApiResponse<List<FarmCamera>> byFarm(@PathVariable String farmId) { return ApiResponse.success(service.byFarm(farmId)); }
    @PutMapping("/{id}") @PreAuthorize("hasAnyRole('SUPER_ADMIN','ADMIN')")
    public ApiResponse<FarmCamera> update(@PathVariable String id, @RequestBody FarmCamera body) { return ApiResponse.success(service.update(id, body)); }
    @PatchMapping(value="/{id}/snapshot", consumes=MediaType.MULTIPART_FORM_DATA_VALUE)
    @PreAuthorize("hasAnyRole('SUPER_ADMIN','ADMIN','FIELD_STAFF')")
    public ApiResponse<FarmCamera> snapshot(@PathVariable String id, @RequestParam MultipartFile file) {
        return ApiResponse.success(service.updateSnapshot(id, file));
    }
    @DeleteMapping("/{id}") @PreAuthorize("hasAnyRole('SUPER_ADMIN','ADMIN')")
    public ApiResponse<Void> delete(@PathVariable String id) { service.deactivate(id); return ApiResponse.success("Deactivated", null); }
}
