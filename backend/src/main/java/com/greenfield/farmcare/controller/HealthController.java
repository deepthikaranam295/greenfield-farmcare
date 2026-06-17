package com.greenfield.farmcare.controller;
import com.greenfield.farmcare.dto.ApiResponse;
import org.springframework.web.bind.annotation.*;
import java.util.Map;
@RestController @RequestMapping("/api/v1/health")
public class HealthController {
    @GetMapping public ApiResponse<Map<String,String>> health() { return ApiResponse.success(Map.of("status","UP")); }
}
