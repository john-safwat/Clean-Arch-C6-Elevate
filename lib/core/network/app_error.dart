abstract class AppError {
  Exception? exception;
  String? message;

  AppError(this.message, this.exception);
}

class TimeoutAppError extends AppError {
  TimeoutAppError(super.message, super.exception);
}

class BadCredintialsAppError extends AppError {
  BadCredintialsAppError(super.message, super.exception);
}

class ServerErrorAppError extends AppError {
  ServerErrorAppError(super.message, super.exception);
}

class IgnoreAppError extends AppError {
  IgnoreAppError() : super(null, null);
}

class ForceLogin extends AppError{
  ForceLogin() : super(null, null);
}

class BadResponseError extends AppError{
  BadResponseError(String message) : super(message, null);
}