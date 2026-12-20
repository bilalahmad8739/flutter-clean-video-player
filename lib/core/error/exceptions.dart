/// Thrown by data sources. Repositories turn these into [Failure]s.
class ServerException implements Exception {
  const ServerException([this.message]);
  final String? message;
}

class CacheException implements Exception {
  const CacheException([this.message]);
  final String? message;
}
