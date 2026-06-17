# GreenField Farm Care - Flutter App Setup

## Prerequisites

1. Install Flutter SDK: https://docs.flutter.dev/get-started/install
2. Run `flutter doctor` to verify setup
3. Spring Boot backend running (from the OpenHands conversation)
4. Keycloak identity server configured

## Quick Start

```bash
# Navigate to project
cd greenfield_farmcare_flutter

# Install dependencies
flutter pub get

# Run on Android/iOS device
flutter run

# Build APK
flutter build apk --release

# Build for iOS
flutter build ios --release
```

## Configuration

Edit `lib/core/constants/api_constants.dart` to point to your backend:

```dart
static const String baseUrl = 'http://YOUR_BACKEND_IP:8080/api/v1';
static const String keycloakBaseUrl = 'http://YOUR_KEYCLOAK_IP:8081';
static const String keycloakRealm = 'greenfield';
static const String keycloakClientId = 'greenfield-app';
```

## Keycloak Setup

1. Create realm: `greenfield`
2. Create client: `greenfield-app` (public client)
3. Set Valid Redirect URIs: `com.greenfield.farmcare://callback`
4. Set Web Origins: `*`
5. Create roles: `SUPER_ADMIN`, `ADMIN`, `FIELD_STAFF`, `CUSTOMER`
6. Assign roles to test users

## App Features

| Screen | Roles |
|--------|-------|
| Login | All |
| Dashboard | All |
| Farms (all) | SUPER_ADMIN, ADMIN |
| My Farms | CUSTOMER |
| Farm Detail | ADMIN, CUSTOMER (own) |
| Add Farm | ADMIN only |
| Farm Updates | ADMIN, FIELD_STAFF, CUSTOMER (own) |
| Add Update | FIELD_STAFF, ADMIN |
| Upload Photos | FIELD_STAFF, ADMIN |
| Live Camera | ADMIN, CUSTOMER (own) |
| Users | SUPER_ADMIN, ADMIN |
| Notifications | All (own), ADMIN (all) |

## Architecture

```
lib/
├── main.dart              # App entry point
├── app.dart               # Router + Provider setup
├── core/
│   ├── constants/         # API URLs, app constants
│   ├── theme/             # Green color theme
│   ├── utils/             # Secure storage, date formatter
│   └── widgets/           # Shared UI components
├── models/                # Data models (JSON serializable)
├── services/              # REST API calls
├── providers/             # State management (Provider)
└── screens/               # UI screens
    ├── auth/              # Splash, Login (Keycloak)
    ├── dashboard/         # Home with stats + quick actions
    ├── farms/             # Farm list, detail, add
    ├── farm_updates/      # Updates list, detail, add + photo upload
    ├── users/             # User list, detail (Admin only)
    ├── notifications/     # WhatsApp/Email/Push notifications
    └── cameras/           # CCTV grid + HLS live stream viewer
```

## API Endpoints Connected

- `POST/GET /api/v1/users` - User management
- `POST/GET/PUT/PATCH /api/v1/farms` - Farm CRUD
- `GET /api/v1/farms/my-farms` - Customer's farms
- `POST/GET /api/v1/farm-updates` - Field reports
- `POST /api/v1/farm-updates/{id}/photos` - MinIO photo upload
- `GET /api/v1/notifications/my` - User's notifications
- `GET /api/v1/notifications` - All notifications (Admin)
- `POST/GET/PUT/DELETE /api/v1/cameras` - Camera management
- `PATCH /api/v1/cameras/{id}/snapshot` - Upload snapshot

## Android Config

The `android/app/src/main/AndroidManifest.xml` already includes:
- Keycloak OAuth2 custom URI scheme: `com.greenfield.farmcare`
- Camera permission
- Internet permission

## iOS Config

`ios/Runner/Info.plist` includes:
- Custom URL scheme for Keycloak: `com.greenfield.farmcare`
- NSCameraUsageDescription
- NSPhotoLibraryUsageDescription
