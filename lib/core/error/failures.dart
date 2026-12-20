import 'package:equatable/equatable.dart';

/// Base class for every error that can reach the presentation layer.
abstract class Failure extends Equatable {
  const Failure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class ServerFailure extends Failure {
  const ServerFailure([super.message = 'Could not load videos. Please try again.']);
}

class CacheFailure extends Failure {
  const CacheFailure([super.message = 'Could not read saved data on this device.']);
}
