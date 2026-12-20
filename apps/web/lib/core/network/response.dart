class Response<T> {
  final T? data;
  final int? statusCode;
  final Map<String, dynamic> headers;

  const Response({this.data, this.statusCode, this.headers = const {}});
}
