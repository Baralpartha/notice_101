sealed class AppFailure {
  const AppFailure(this.messageKey);

  final String messageKey;
}

final class NetworkFailure extends AppFailure {
  const NetworkFailure() : super('error.network');
}

final class ServerFailure extends AppFailure {
  const ServerFailure() : super('error.generic');
}
