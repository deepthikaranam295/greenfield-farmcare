package com.greenfield.farmcare.controller;
import com.greenfield.farmcare.dto.ApiResponse;
import com.greenfield.farmcare.model.DocumentType;
import com.greenfield.farmcare.model.FarmDocument;
import com.greenfield.farmcare.service.FarmDocumentService;
import com.greenfield.farmcare.service.UserService;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import lombok.RequiredArgsConstructor;
import org.springframework.http.MediaType;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import java.util.List;
@RestController @RequestMapping("/api/v1/farm-documents") @RequiredArgsConstructor @SecurityRequirement(name="bearerAuth")
public class FarmDocumentController {
    private final FarmDocumentService service;
    private final UserService userService;
    @PostMapping(consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    @PreAuthorize("hasAnyRole('SUPER_ADMIN','ADMIN','FIELD_STAFF')")
    public ApiResponse<FarmDocument> upload(@RequestParam String farmId, @RequestParam DocumentType documentType,
            @RequestParam String title, @RequestParam MultipartFile file) {
        return ApiResponse.success(service.upload(farmId, documentType, title, userService.getCurrentUser().getId(), file));
    }
    @GetMapping("/farm/{farmId}") @PreAuthorize("hasAnyRole('SUPER_ADMIN','ADMIN') or @farmService.canAccessFarm(#farmId)")
    public ApiResponse<List<FarmDocument>> byFarm(@PathVariable String farmId) { return ApiResponse.success(service.byFarm(farmId)); }
}
