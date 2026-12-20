import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:portfolio_web/core/network/is_localhost.dart';

class LocalMockInterceptor extends Interceptor {
  static const Map<String, String> _routeAssets = {
    '/about': 'assets/mock/about.json',
    '/projects': 'assets/mock/projects.json',
    '/educations': 'assets/mock/educations.json',
    '/work-experiences': 'assets/mock/work_experiences.json',
    '/skills': 'assets/mock/skills.json',
    '/social-contacts': 'assets/mock/social_contacts.json',
  };

  final Duration delay;
  final AssetBundle? bundle;
  final bool Function() isLocalhostCheck;

  const LocalMockInterceptor({
    this.delay = const Duration(milliseconds: 250),
    this.bundle,
    this.isLocalhostCheck = isLocalhost,
  });

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (!isLocalhostCheck() || options.method.toUpperCase() != 'GET') {
      handler.next(options);
      return;
    }

    final assetPath = _resolveAssetPath(options.path);
    if (assetPath == null) {
      handler.next(options);
      return;
    }

    if (delay > Duration.zero) {
      await Future<void>.delayed(delay);
    }

    final rawJson = await (bundle ?? rootBundle).loadString(assetPath);
    final decoded = jsonDecode(rawJson);

    handler.resolve(
      Response<dynamic>(
        requestOptions: options,
        statusCode: 200,
        data: decoded,
      ),
    );
  }

  String? _resolveAssetPath(String rawPath) {
    final normalized = _normalizePath(rawPath);
    return _routeAssets[normalized];
  }

  String _normalizePath(String rawPath) {
    var path = rawPath.split('?').first.trim();
    if (!path.startsWith('/')) {
      path = '/$path';
    }
    if (path.startsWith('/api/')) {
      path = path.substring(4);
    } else if (path == '/api') {
      path = '/';
    }
    if (path.length > 1 && path.endsWith('/')) {
      path = path.substring(0, path.length - 1);
    }
    return path;
  }
}
