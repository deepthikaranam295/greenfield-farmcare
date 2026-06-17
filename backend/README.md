# GreenField Farm Care

Spring Boot 3 farm management platform aligned with the target architecture.

## Stack

| Layer | Technology |
|-------|------------|
| API | Spring Boot 3.2, Java 17 |
| Database | MongoDB (Atlas or local via Docker) |
| Auth | Keycloak JWT + Admin API for user provisioning |
| Files | MinIO (documents, photos, progress videos, camera snapshots) |
| Notifications | WhatsApp (Meta Cloud API) |
| Live cameras | MediaMTX (RTSP → HLS); app stores `hlsStreamUrl` only — **no CCTV recording** |

## MongoDB collections (12/12)

- `users`, `farms`, `vendors`, `serviceTemplates`, `farmServices`
- `farmUpdates`, `farmExpenses`, `farmDocuments`, `farmQuotations`
- `farmCameras`, `notifications`, `leads`

## Quick start

### 1. Infrastructure

```bash
docker compose up -d
```

Services: MongoDB `27017`, MinIO `9000/9001`, Keycloak `8180`, MediaMTX HLS `8888`.

### 2. Configure Keycloak

1. Open http://localhost:8180 — admin / admin
2. Create realm `greenfield`
3. Create roles: `SUPER_ADMIN`, `ADMIN`, `FIELD_STAFF`, `CUSTOMER`
4. Create client `greenfield-farmcare-api` (confidential or bearer-only for resource server)

### 3. Run API

```bash
export MONGODB_URI=mongodb://localhost:27017/greenfield-farmcare
export KEYCLOAK_JWK_SET_URI=http://localhost:8180/realms/greenfield/protocol/openid-connect/certs
export KEYCLOAK_ENABLED=true
export KEYCLOAK_SERVER_URL=http://localhost:8180

mvn spring-boot:run
```

Swagger: http://localhost:8080/swagger-ui.html

## API modules

| Module | Base path |
|--------|-----------|
| Users | `/api/v1/users` |
| Farms | `/api/v1/farms` |
| Farm updates | `/api/v1/farm-updates` |
| Vendors | `/api/v1/vendors` |
| Service templates | `/api/v1/service-templates` |
| Farm services | `/api/v1/farm-services` |
| Expenses | `/api/v1/farm-expenses` |
| Documents | `/api/v1/farm-documents` |
| Quotations | `/api/v1/farm-quotations` |
| Leads | `/api/v1/leads` |
| Cameras | `/api/v1/cameras` |
| Notifications | `/api/v1/notifications` |

## MinIO folder layout

```
farm-documents/{farmId}/{documentType}/   # deeds, surveys, invoices, etc.
farm-photos/{farmId}/{yyyy/MM/dd}/        # field visit photos & progress videos
farm-cameras/{farmId}/                    # optional camera snapshots only
```

## Live streaming

```
RTSP Camera → MediaMTX → HLS (port 8888) → Flutter app
```

Store the HLS URL in `farmCameras.hlsStreamUrl`. Spring Boot does not store video recordings.

## User provisioning

`POST /api/v1/users?password=...` creates the user in **Keycloak** (when `keycloak.enabled=true`) and MongoDB. Set `keycloak.enabled=false` for local dev without Keycloak.
