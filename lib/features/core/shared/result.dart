sealed class Result<TSuccess, TFailure> {
  Future<T> fold<T>(
    Future<T> Function(TSuccess) onSuccess,
    Future<T> Function(TFailure) onFailure,
  ) async {
    if (this is Success<TSuccess, TFailure>) {
      return await onSuccess((this as Success<TSuccess, TFailure>)._result);
    } else {
      return await onFailure((this as Failure<TSuccess, TFailure>)._result);
    }
  }
}

class Success<TSuccess, TFailure> extends Result<TSuccess, TFailure> {
  final TSuccess _result;
  Success(this._result);
}

class Failure<TSuccess, TFailure> extends Result<TSuccess, TFailure> {
  final TFailure _result;
  Failure(this._result);
}
