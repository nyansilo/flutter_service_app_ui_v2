/// Base contract for all application-wide business logic failures.
///
/// Unlike exceptions, failures are treated as expected domain-level outcomes
/// passed downstream directly to the presentation layer.
abstract class Failure {
  final String message;

  const Failure(this.message);
}

/// Represents remote server errors, bad API responses, or backend validations.
class ServerFailure extends Failure {
  const ServerFailure(super.message);
}

/// Represents local device errors, storage reads/writes, or cache misses.
class CacheFailure extends Failure {
  const CacheFailure(super.message);
}

/// Represents a complete lack of internet connectivity or request timeouts.
class NetworkFailure extends Failure {
  const NetworkFailure(super.message);
}
