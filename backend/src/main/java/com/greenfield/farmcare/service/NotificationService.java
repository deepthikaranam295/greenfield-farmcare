package com.greenfield.farmcare.service;
import com.greenfield.farmcare.model.*;
import com.greenfield.farmcare.repository.NotificationRepository;
import com.greenfield.farmcare.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import java.time.Instant;
import java.util.List;
@Service @RequiredArgsConstructor
public class NotificationService {
    private final NotificationRepository notificationRepository;
    private final UserRepository userRepository;
    private final WhatsAppService whatsAppService;
    public List<Notification> myNotifications(String userId) { return notificationRepository.findByRecipientIdOrderByCreatedAtDesc(userId); }
    public Notification sendWhatsApp(String recipientId, MessageType type, String message) {
        var user = userRepository.findById(recipientId).orElseThrow();
        try { if (user.getPhone() != null) whatsAppService.sendMessage(user.getPhone(), message); } catch (Exception ignored) {}
        return log(recipientId, NotificationChannel.WHATSAPP, type, message, NotificationStatus.SENT);
    }
    public void notifyFarmUpdateSubmitted(String farmId) {
        userRepository.findByRole(Role.ADMIN).forEach(admin ->
            sendWhatsApp(admin.getId(), MessageType.REPORT_READY,
                "New farm update submitted for farm " + farmId));
        userRepository.findByRole(Role.SUPER_ADMIN).forEach(admin ->
            sendWhatsApp(admin.getId(), MessageType.REPORT_READY,
                "New farm update submitted for farm " + farmId));
    }

    private Notification log(String recipientId, NotificationChannel ch, MessageType type, String body, NotificationStatus st) {
        return notificationRepository.save(Notification.builder().recipientId(recipientId).channel(ch)
            .messageType(type).messageBody(body).status(st).sentAt(Instant.now()).build());
    }
}
