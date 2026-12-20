import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio_web/core/network/is_localhost.dart';
import 'package:portfolio_web/core/network/local_mock_interceptor.dart';

class _FakeAssetBundle extends CachingAssetBundle {
  final Map<String, String> _assets;

  _FakeAssetBundle(this._assets);

  @override
  Future<ByteData> load(String key) async {
    final content = _assets[key];
    if (content == null) {
      throw StateError('Asset not found: $key');
    }
    return ByteData.sublistView(Uint8List.fromList(utf8.encode(content)));
  }

  @override
  Future<String> loadString(String key, {bool cache = true}) async {
    final content = _assets[key];
    if (content == null) {
      throw StateError('Asset not found: $key');
    }
    return content;
  }
}

class _FakeRequestInterceptorHandler extends RequestInterceptorHandler {
  Response<dynamic>? resolvedResponse;
  RequestOptions? forwardedOptions;

  @override
  void resolve(
    Response<dynamic> response, [
    bool callFollowingResponseInterceptor = false,
  ]) {
    resolvedResponse = response;
  }

  @override
  void next(RequestOptions requestOptions) {
    forwardedOptions = requestOptions;
  }
}

void main() {
  group('isLocalhost', () {
    test(
      'returns true for localhost, loopback, 0.0.0.0, and 192.168.* hosts',
      () {
        expect(isLocalhost(Uri.parse('http://localhost:8080/')), isTrue);
        expect(isLocalhost(Uri.parse('http://127.0.0.1:8080/')), isTrue);
        expect(isLocalhost(Uri.parse('http://0.0.0.0:8080/')), isTrue);
        expect(isLocalhost(Uri.parse('http://192.168.1.15:8080/')), isTrue);
      },
    );

    test('returns false for production host', () {
      expect(isLocalhost(Uri.parse('https://thiagoodev.com.br/')), isFalse);
    });
  });

  group('LocalMockInterceptor', () {
    test(
      'resolves mapped GET route with 200 and parsed JSON on localhost',
      () async {
        final bundle = _FakeAssetBundle({
          'assets/mock/about.json': '{"uuid":"1","name":"Thiago Sousa"}',
        });
        final interceptor = LocalMockInterceptor(
          delay: Duration.zero,
          bundle: bundle,
          isLocalhostCheck: () => true,
        );
        final handler = _FakeRequestInterceptorHandler();
        final options = RequestOptions(path: '/about', method: 'GET');

        await interceptor.onRequest(options, handler);

        expect(handler.forwardedOptions, isNull);
        expect(handler.resolvedResponse?.statusCode, 200);
        expect(handler.resolvedResponse?.data, {
          'uuid': '1',
          'name': 'Thiago Sousa',
        });
      },
    );

    test('forwards request when not running on localhost', () async {
      final interceptor = LocalMockInterceptor(
        delay: Duration.zero,
        bundle: _FakeAssetBundle(const {}),
        isLocalhostCheck: () => false,
      );
      final handler = _FakeRequestInterceptorHandler();
      final options = RequestOptions(path: '/about', method: 'GET');

      await interceptor.onRequest(options, handler);

      expect(handler.resolvedResponse, isNull);
      expect(handler.forwardedOptions, same(options));
    });

    test('forwards request when route is not mapped', () async {
      final interceptor = LocalMockInterceptor(
        delay: Duration.zero,
        bundle: _FakeAssetBundle(const {}),
        isLocalhostCheck: () => true,
      );
      final handler = _FakeRequestInterceptorHandler();
      final options = RequestOptions(path: '/unknown-route', method: 'GET');

      await interceptor.onRequest(options, handler);

      expect(handler.resolvedResponse, isNull);
      expect(handler.forwardedOptions, same(options));
    });
  });
}
