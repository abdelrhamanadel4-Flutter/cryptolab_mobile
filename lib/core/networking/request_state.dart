import 'package:freezed_annotation/freezed_annotation.dart';

import 'api_error_model.dart';

part 'request_state.freezed.dart';

/// Shared async state used by screens that load a single section.
@freezed
abstract class RequestState<T> with _$RequestState<T> {
  const factory RequestState.initial() = RequestInitial<T>;
  const factory RequestState.loading() = RequestLoading<T>;
  const factory RequestState.success(T data) = RequestSuccess<T>;
  const factory RequestState.empty() = RequestEmpty<T>;
  const factory RequestState.error(ApiErrorModel error) = RequestError<T>;
}
