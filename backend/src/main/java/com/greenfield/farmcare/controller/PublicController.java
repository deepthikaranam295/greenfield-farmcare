package com.greenfield.farmcare.controller;

import com.greenfield.farmcare.dto.ApiResponse;
import com.greenfield.farmcare.model.Lead;
import com.greenfield.farmcare.model.LeadSource;
import com.greenfield.farmcare.model.LeadStatus;
import com.greenfield.farmcare.service.LeadService;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/v1/public")
@RequiredArgsConstructor
@Tag(name = "Public")
public class PublicController {

    private final LeadService leadService;

    public record ContactRequest(
        String name,
        String whatsapp,
        String city,
        String farmLocation,
        String farmSize,
        List<String> services
    ) {}

    @PostMapping("/contact")
    @ResponseStatus(HttpStatus.CREATED)
    public ApiResponse<Lead> submitContact(@RequestBody ContactRequest req) {
        String notes = String.format(
            "City: %s | Farm Location: %s | Farm Size: %s | Services: %s",
            req.city(), req.farmLocation(), req.farmSize(),
            req.services() != null ? String.join(", ", req.services()) : "Not specified"
        );

        Lead lead = Lead.builder()
            .name(req.name())
            .phone("+91" + req.whatsapp())
            .notes(notes)
            .source(LeadSource.WEBSITE)
            .status(LeadStatus.NEW)
            .build();

        return ApiResponse.success(leadService.create(lead));
    }
}
