abstract class ApiException implements Exception {
  final String message;
  final int? code;
  ApiException({required this.message, this.code = 0});

  @override
  String toString() => 'ApiException:(code:$code, messaag:$message)';
}

class NetworkException extends ApiException {
  NetworkException(String message) : super(message: message);
}

class UnauthorizedException extends ApiException {
  UnauthorizedException(String message) : super(code: 401, message: message);
}

class BadRequestException extends ApiException {
  BadRequestException(String message) : super(message: message, code: 400);
}

class NotFoundException extends ApiException {
  NotFoundException(String message) : super(message: message, code: 404);
}

class ServerErrorException extends ApiException {
  ServerErrorException(String message, {super.code = null})
    : super(message: message);
}

class UnKnownException extends ApiException {
  UnKnownException(String message) : super(message: message);
}
