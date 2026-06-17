package com.greenfield.farmcare.service;
import com.greenfield.farmcare.config.KeycloakProperties;
import com.greenfield.farmcare.exception.FileStorageException;
import com.greenfield.farmcare.model.Role;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.keycloak.admin.client.Keycloak;
import org.keycloak.admin.client.KeycloakBuilder;
import org.keycloak.admin.client.resource.RealmResource;
import org.keycloak.admin.client.resource.UsersResource;
import org.keycloak.representations.idm.CredentialRepresentation;
import org.keycloak.representations.idm.UserRepresentation;
import org.springframework.stereotype.Service;
import jakarta.ws.rs.core.Response;
import java.util.List;
import java.util.Map;

@Slf4j @Service @RequiredArgsConstructor
public class KeycloakAdminService {
    private final KeycloakProperties props;

    public String createUser(String email, String name, String password, Role role) {
        if (!props.isEnabled()) return "local-" + email;
        try (Keycloak kc = adminClient()) {
            UsersResource users = realm(kc).users();
            var u = new UserRepresentation();
            u.setEnabled(true);
            u.setUsername(email);
            u.setEmail(email);
            u.setFirstName(name);
            u.setEmailVerified(true);
            Response r = users.create(u);
            if (r.getStatus() >= 400) throw new FileStorageException("Keycloak create failed: " + r.getStatus());
            String id = r.getLocation().getPath().replaceAll(".*/([^/]+)$", "$1");
            setPassword(users, id, password);
            assignRole(realm(kc), id, role.name());
            return id;
        } catch (Exception e) {
            throw new FileStorageException("Keycloak error: " + e.getMessage(), e);
        }
    }

    public void disableUser(String keycloakId) {
        if (!props.isEnabled() || keycloakId.startsWith("local-")) return;
        try (Keycloak kc = adminClient()) {
            var u = realm(kc).users().get(keycloakId).toRepresentation();
            u.setEnabled(false);
            realm(kc).users().get(keycloakId).update(u);
        } catch (Exception e) {
            log.warn("Failed to disable Keycloak user {}: {}", keycloakId, e.getMessage());
        }
    }

    private Keycloak adminClient() {
        return KeycloakBuilder.builder()
            .serverUrl(props.getServerUrl()).realm("master")
            .clientId("admin-cli").username(props.getAdminUsername())
            .password(props.getAdminPassword()).build();
    }

    private RealmResource realm(Keycloak kc) { return kc.realm(props.getRealm()); }

    private void setPassword(UsersResource users, String id, String password) {
        var cred = new CredentialRepresentation();
        cred.setType(CredentialRepresentation.PASSWORD);
        cred.setTemporary(false);
        cred.setValue(password);
        users.get(id).resetPassword(cred);
    }

    private void assignRole(RealmResource realm, String userId, String roleName) {
        var roles = realm.roles().list();
        roles.stream().filter(r -> r.getName().equalsIgnoreCase(roleName)).findFirst()
            .ifPresent(r -> realm.users().get(userId).roles().realmLevel()
                .add(List.of(realm.roles().get(r.getName()).toRepresentation())));
    }
}
