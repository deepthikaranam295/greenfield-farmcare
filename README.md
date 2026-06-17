# GreenField Farm Care

Farm Management Platform for Anantapur region — built for SUPER_ADMIN, ADMIN, FIELD_STAFF, and CUSTOMER roles.

---

## Tech Stack

| Layer | Technology |
|---|---|
| Backend API | Spring Boot 3.4.1 (Java 17) |
| Mobile App | Flutter 3.44.2 (Dart) |
| Database | MongoDB 7 |
| Auth | Keycloak 23.0 (OAuth2 / OIDC) |
| File Storage | MinIO |
| Camera Streams | MediaMTX (HLS/RTSP) |

---

## Project Structure

```
GreenField-FarmCare/
├── backend/      Spring Boot REST API
└── frontend/     Flutter mobile app
```

---

## Prerequisites

- [Docker Desktop](https://www.docker.com/products/docker-desktop/) (runs MongoDB, Keycloak, MinIO, MediaMTX)
- Java 17+ (JDK)
- Maven 3.8+
- [Flutter SDK 3.44+](https://flutter.dev/docs/get-started/install)
- Android Studio (for Android emulator) or a physical Android device

---

## Quick Start

### 1. Start infrastructure (MongoDB, Keycloak, MinIO, MediaMTX)
```bash
cd backend
docker-compose up -d
```

### 2. Start Spring Boot backend
```bash
cd backend
mvn spring-boot:run
```
API runs at: http://localhost:8080
Swagger UI: http://localhost:8080/swagger-ui/index.html

### 3. Run Flutter app
```bash
cd frontend
flutter pub get
flutter run
```

---

## Service Ports

| Service | Port | URL |
|---|---|---|
| Spring Boot API | 8080 | http://localhost:8080 |
| Keycloak | 8180 | http://localhost:8180 |
| MongoDB | 27017 | mongodb://localhost:27017 |
| MinIO Console | 9001 | http://localhost:9001 |
| MediaMTX | 8888 | http://localhost:8888 |

---

## Keycloak Setup (first time)

Realm: `greenfield`
Client ID: `greenfield-flutter`

The `docker-compose.yml` starts Keycloak but you must create the realm and users on first run.
See `backend/infra/` for any seed scripts.

---

## Test Credentials

| Username | Password | Role |
|---|---|---|
| superadmin | Test@1234 | SUPER_ADMIN |
| admin1 | Test@1234 | ADMIN |
| fieldstaff1 | Test@1234 | FIELD_STAFF |
| customer1 | Test@1234 | CUSTOMER |

Keycloak Admin Console: http://localhost:8180 — login: `admin` / `admin`
MinIO Console: http://localhost:9001 — login: `minioadmin` / `minioadmin`

---

## API Endpoints (summary)

| Method | Endpoint | Role |
|---|---|---|
| GET | /api/v1/users/me | All |
| GET | /api/v1/users | ADMIN+ |
| POST | /api/v1/farms | ADMIN+ |
| GET | /api/v1/farms | ADMIN+ |
| GET | /api/v1/farms/my-farms | CUSTOMER |
| POST | /api/v1/farm-updates | FIELD_STAFF |
| GET | /api/v1/farm-updates/farm/{id} | ADMIN+ |
| GET | /api/v1/cameras/farm/{id} | ADMIN+ |
| GET | /api/v1/notifications/my | All |

Full API docs: http://localhost:8080/swagger-ui/index.html
