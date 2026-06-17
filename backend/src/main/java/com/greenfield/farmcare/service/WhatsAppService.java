package com.greenfield.farmcare.service;
import com.greenfield.farmcare.exception.FileStorageException;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.*;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;
import java.util.Map;
@Slf4j @Service
public class WhatsAppService {
    private final RestTemplate restTemplate;
    @Value("${whatsapp.api-token:}") private String token;
    @Value("${whatsapp.phone-number-id:}") private String phoneId;
    @Value("${whatsapp.api-version:v17.0}") private String version;
    public WhatsAppService(RestTemplate restTemplate) { this.restTemplate = restTemplate; }
    public void sendMessage(String phone, String message) {
        if (token == null || token.isBlank()) { log.warn("WhatsApp not configured"); return; }
        var headers = new HttpHeaders(); headers.setBearerAuth(token); headers.setContentType(MediaType.APPLICATION_JSON);
        var body = Map.of("messaging_product","whatsapp","to", phone,"type","text","text", Map.of("body", message));
        var url = "https://graph.facebook.com/" + version + "/" + phoneId + "/messages";
        restTemplate.exchange(url, HttpMethod.POST, new HttpEntity<>(body, headers), String.class);
    }
}
