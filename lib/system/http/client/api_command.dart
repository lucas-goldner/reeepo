import 'package:reeepo/system/http/model/api_request.dart';

typedef RequestExecutor<T> = Future<T> Function(ApiRequest<T> request);
typedef ErrorRecovery<T> = Future<void> Function(dynamic error);

class ApiCommand<T> {
  ApiCommand({
    required this.request,
    required this.execute,
    required this.recover,
  });

  factory ApiCommand.request(
    ApiRequest<T> request, {
    required RequestExecutor<T> execute,
    required ErrorRecovery<T> recover,
  }) {
    return ApiCommand(
      request: request,
      execute: execute,
      recover: recover,
    );
  }

  final ApiRequest<T> request;
  final RequestExecutor<T> execute;
  final ErrorRecovery<T> recover;
}
