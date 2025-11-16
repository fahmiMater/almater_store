// core/result.dart
import 'package:almater_store/core/exception.dart';

class Result<T> {
  final T? data;
  final ApiException? error;

  Result._({this.data, this.error});

  bool get isSuccess => error == null && data != null;

  factory Result.success(T data) => Result._(data: data);

  factory Result.failure(ApiException error) => Result._(error: error);
}
