class HttpClientException implements Exception {
  final String message;
  final int? statusCode;
  final Object? cause;

  const HttpClientException({
    required this.message,
    this.statusCode,
    this.cause,
  });

  @override
  String toString() {
    if (statusCode != null) {
      return 'HttpClientException($statusCode): $message';
    }
    return 'HttpClientException: $message';
  }
}
