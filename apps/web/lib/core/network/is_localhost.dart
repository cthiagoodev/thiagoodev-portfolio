bool isLocalhost([Uri? baseUri]) {
  final host = (baseUri ?? Uri.base).host.toLowerCase();
  return host == 'localhost' ||
      host == '127.0.0.1' ||
      host == '0.0.0.0' ||
      host.startsWith('192.168.');
}
