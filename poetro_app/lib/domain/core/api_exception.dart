class ApiException implements Exception {
  final String message;
  final int? code;

  const ApiException({required this.message, this.code});

  @override
  String toString() => 'ApiException{message: $message, code: $code}';
}
