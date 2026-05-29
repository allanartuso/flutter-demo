import 'package:dio/dio.dart';

class RequestUtils {
  CancelToken? cancelToken;

  Future<T> cancelableRequest<T>(
      Future<T> Function(CancelToken) request) async {
    if (cancelToken != null) {
      cancelToken!.cancel();
      cancelToken = CancelToken();
    } else {
      cancelToken = CancelToken();
    }

    // try {
    return await request(cancelToken!);
    // } catch (error) {
    //   // Handle cancellation error
    // }
  }
}
