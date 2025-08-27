class AppException implements Exception {
  final String message;
  final int? code;

  AppException({required this.message, this.code});

  @override
  String toString() => message;

  factory AppException.fromDio(dynamic error) {
    final code = error.response?.statusCode;
    final message = error.response?.data['error']?['message'] ?? error.message ?? 'Error de red';
    return AppException(message: message, code: code);
  }
}
