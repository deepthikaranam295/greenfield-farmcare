package com.greenfield.farmcare.controller;
import com.greenfield.farmcare.dto.ApiResponse;
import com.greenfield.farmcare.model.FarmUpdate;
import com.greenfield.farmcare.service.FarmUpdateService;
import com.greenfield.farmcare.service.UserService;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import lombok.RequiredArgsConstructor;
import org.springframework.http.MediaType;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import java.util.List;
@RestController @RequestMapping("/api/v1/farm-updates") @RequiredArgsConstructor @SecurityRequirement(name="bearerAuth")
public class FarmUpdateController {
    private final FarmUpdateService service;
    private final UserService userService;
    @PostMapping(consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    @PreAuthorize("hasRole('FIELD_STAFF')")
    public ApiResponse<FarmUpdate> create(@RequestPart FarmUpdate update, @RequestPart(required=false) List<MultipartFile> photos) {
        update.setSubmittedBy(userService.getCurrentUser().getId());
        return ApiResponse.success(service.create(update, photos));
    }
    @GetMapping("/farm/{farmId}")
    @PreAuthorize("hasAnyRole('SUPER_ADMIN','ADMIN') or @farmUpdateService.canAccess(#farmId)")
    public ApiResponse<List<FarmUpdate>> byFarm(@PathVariable String farmId) { return ApiResponse.success(service.byFarm(farmId)); }
}
