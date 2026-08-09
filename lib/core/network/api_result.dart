sealed class Result<T, E extends Exception> {
  const Result();
  bool get isSuccess => this is Success<T, E>;
  bool get isFailure => this is Failure<T, E>;
  T get data => (this as Success<T, E>).data;
  E get error => (this as Failure<T, E>).error;

  R fold<R>(R Function(E error) onFailure, R Function(T data) onSuccess) {
    if (this is Success<T, E>) {
      return onSuccess((this as Success<T, E>).data);
    } else {
      return onFailure((this as Failure<T, E>).error);
    }
  }
}

class Success<T, E extends Exception> extends Result<T, E> {
  final T data;
  const Success(this.data);
}

class Failure<T, E extends Exception> extends Result<T, E> {
  final E error;
  const Failure(this.error);
}