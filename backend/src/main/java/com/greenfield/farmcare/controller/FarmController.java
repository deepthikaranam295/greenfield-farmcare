package com.greenfield.farmcare.controller;
import com.greenfield.farmcare.dto.ApiResponse;
import com.greenfield.farmcare.model.Farm;
import com.greenfield.farmcare.model.FarmStatus;
import com.greenfield.farmcare.service.FarmService;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import lombok.RequiredArgsConstructor;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;
import java.util.List; import java.util.Map;
@RestController @RequestMapping("/api/v1/farms") @RequiredArgsConstructor @SecurityRequirement(name="bearerAuth")
public class FarmController {
    private final FarmService farmService;
    @PostMapping @PreAuthorize("hasAnyRole('SUPER_ADMIN','ADMIN')")
    public ApiResponse<Farm> create(@RequestBody Farm farm) { return ApiResponse.success(farmService.create(farm)); }
    @GetMapping @PreAuthorize("hasAnyRole('SUPER_ADMIN','ADMIN')")
    public ApiResponse<List<Farm>> all() { return ApiResponse.success(farmService.getAll()); }
    @GetMapping("/{id}") @PreAuthorize("hasAnyRole('SUPER_ADMIN','ADMIN') or @farmService.canAccessFarm(#id)")
    public ApiResponse<Farm> one(@PathVariable String id) { return ApiResponse.success(farmService.getById(id)); }
    @GetMapping("/my-farms") @PreAuthorize("hasRole('CUSTOMER')")
    public ApiResponse<List<Farm>> myFarms() { return ApiResponse.success(farmService.getMyFarms()); }
    @PutMapping("/{id}") @PreAuthorize("hasAnyRole('SUPER_ADMIN','ADMIN')")
    public ApiResponse<Farm> update(@PathVariable String id, @RequestBody Farm farm) { return ApiResponse.success(farmService.update(id, farm)); }
    @PatchMapping("/{id}/status") @PreAuthorize("hasAnyRole('SUPER_ADMIN','ADMIN')")
    public ApiResponse<Farm> status(@PathVariable String id, @RequestBody Map<String,FarmStatus> body) {
        return ApiResponse.success(farmService.updateStatus(id, body.get("status")));
    }
}
