import 'dart:async';
import 'package:app_links/app_links.dart';
import 'package:flutter/material.dart';
import 'auth_service.dart';

class DeepLinkService {
  static final AppLinks _appLinks = AppLinks();
  static StreamSubscription? _subscription;
  static Function(Map<String, String>)? _onLoginSuccess;
  static Function(String, String)? _onLoginError;

  static void init({
    required Function(Map<String, String>) onLoginSuccess,
    required Function(String error, String message) onLoginError,
  }) {
    _onLoginSuccess = onLoginSuccess;
    _onLoginError = onLoginError;

    _subscription = _appLinks.uriLinkStream.listen((Uri uri) {
      _handleDeepLink(uri);
    });

    _appLinks.getInitialLink().then((Uri? uri) {
      if (uri != null) {
        _handleDeepLink(uri);
      }
    });
  }

  static void _handleDeepLink(Uri uri) {
    debugPrint('Deep link received: $uri');

    if (uri.scheme != 'myapp') return;

    switch (uri.host) {
      case 'login-success':
        _handleLoginSuccess(uri.queryParameters);
        break;
      case 'login-error':
        _handleLoginError(uri.queryParameters);
        break;
    }
  }

  static void _handleLoginSuccess(Map<String, String> params) {
    final jwt = params['jwt'];
    final userId = params['userId'];
    final email = params['email'];
    final name = params['name'];

    debugPrint('DigiLocker login success!');
    debugPrint('User: $name ($email)');

    if (jwt != null && userId != null && email != null) {
      AuthService.saveLoginData(
        jwt: jwt,
        userId: userId,
        email: email,
        name: name != null ? Uri.decodeComponent(name) : null,
      );

      _onLoginSuccess?.call(params);
    } else {
      _onLoginError?.call('missing_data', 'Login data incomplete');
    }
  }

  static void _handleLoginError(Map<String, String> params) {
    final error = params['error'] ?? 'unknown_error';
    final message = params['message'] ?? 'Login failed';

    debugPrint('DigiLocker login error: $error - $message');

    _onLoginError?.call(error, message);
  }

  static void dispose() {
    _subscription?.cancel();
  }
}
