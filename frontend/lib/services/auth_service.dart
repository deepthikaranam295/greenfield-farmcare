import 'dart:convert';
import 'package:flutter_appauth/flutter_appauth.dart';
import '../core/constants/api_constants.dart';
import '../core/utils/secure_storage.dart';

class AuthService {
  static const _appAuth = FlutterAppAuth();

  static Future<bool> login() async {
    try {
      final result = await _appAuth.authorizeAndExchangeCode(
        AuthorizationTokenRequest(
          ApiConstants.keycloakClientId,
          ApiConstants.keycloakRedirectUri,
          issuer: ApiConstants.keycloakIssuer,
          scopes: ['openid', 'profile', 'email', 'roles'],
        ),
      );

      if (result?.accessToken == null) return false;

      await SecureStorage.saveTokens(
        accessToken: result!.accessToken!,
        refreshToken: result.refreshToken ?? '',
      );

      final claims = _decodeJwtPayload(result.accessToken!);
      await SecureStorage.saveUserInfo(
        userId: claims['sub'] ?? '',
        name: claims['name'] ?? claims['preferred_username'] ?? '',
        email: claims['email'] ?? '',
        role: _extractRole(claims),
      );

      return true;
    } catch (e) {
      return false;
    }
  }

  static Future<bool> refreshToken() async {
    try {
      final refreshToken = await SecureStorage.getRefreshToken();
      if (refreshToken == null || refreshToken.isEmpty) return false;

      final result = await _appAuth.token(
        TokenRequest(
          ApiConstants.keycloakClientId,
          ApiConstants.keycloakRedirectUri,
          issuer: ApiConstants.keycloakIssuer,
          refreshToken: refreshToken,
        ),
      );

      if (result?.accessToken == null) return false;

      await SecureStorage.saveTokens(
        accessToken: result!.accessToken!,
        refreshToken: result.refreshToken ?? refreshToken,
      );

      return true;
    } catch (e) {
      return false;
    }
  }

  static Future<void> logout() async {
    try {
      final token = await SecureStorage.getAccessToken();
      await _appAuth.endSession(
        EndSessionRequest(
          issuer: ApiConstants.keycloakIssuer,
          idTokenHint: token,
          postLogoutRedirectUrl: ApiConstants.keycloakRedirectUri,
        ),
      );
    } finally {
      await SecureStorage.clearAll();
    }
  }

  static Future<bool> isLoggedIn() async {
    final token = await SecureStorage.getAccessToken();
    return token != null && token.isNotEmpty;
  }

  static Map<String, dynamic> _decodeJwtPayload(String token) {
    try {
      final parts = token.split('.');
      if (parts.length != 3) return {};
      final payload = parts[1];
      final normalized = base64Url.normalize(payload);
      final decoded = utf8.decode(base64Url.decode(normalized));
      return Map<String, dynamic>.from(jsonDecode(decoded) as Map);
    } catch (_) {
      return {};
    }
  }

  static String _extractRole(Map<String, dynamic> claims) {
    final realmAccess = claims['realm_access'] as Map?;
    final roles = (realmAccess?['roles'] as List?)?.cast<String>() ?? [];
    const priority = ['SUPER_ADMIN', 'ADMIN', 'FIELD_STAFF', 'CUSTOMER'];
    for (final role in priority) {
      if (roles.contains(role)) return role;
    }
    return roles.isNotEmpty ? roles.first : 'CUSTOMER';
  }
}
