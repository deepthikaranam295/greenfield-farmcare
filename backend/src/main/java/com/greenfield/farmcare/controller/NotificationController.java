package com.greenfield.farmcare.controller;
import com.greenfield.farmcare.dto.ApiResponse;
import com.greenfield.farmcare.model.MessageType;
import com.greenfield.farmcare.model.Notification;
import com.greenfield.farmcare.service.NotificationService;
import com.greenfield.farmcare.service.UserService;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import lombok.RequiredArgsConstructor;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;
import java.util.List; import java.util.Map;
@RestController @RequestMapping("/api/v1/notifications") @RequiredArgsConstructor @SecurityRequirement(name="bearerAuth")
public class NotificationController {
    private final NotificationService notificationService;
    private final UserService userService;
    @GetMapping("/my") public ApiResponse<List<Notification>> my() {
        return ApiResponse.success(notificationService.myNotifications(userService.getCurrentUser().getId()));
    }
    @PostMapping("/whatsapp") @PreAuthorize("hasAnyRole('SUPER_ADMIN','ADMIN')")
    public ApiResponse<Notification> whatsapp(@RequestBody Map<String,String> body) {
        return ApiResponse.success(notificationService.sendWhatsApp(body.get("recipientId"),
            MessageType.valueOf(body.getOrDefault("messageType","ALERT")), body.get("message")));
    }
}
