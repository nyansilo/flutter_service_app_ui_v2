import 'package:dartz/dartz.dart';

import '../error/failure.dart';

/// The standard contract for all application use cases.
/// [Type] is what the usecase returns on success.
/// [Params] is the input data required to execute the usecase.
abstract class UseCase<T, Params> {
  const UseCase();

  Future<Either<Failure, T>> call(Params params);
}

/// Use this class when a use case requires no input parameters.
class NoParams {
  const NoParams();
}
