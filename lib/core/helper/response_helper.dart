import 'package:WinWin/core/services/api/domain/error_handler/network_exceptions.dart';
import 'package:WinWin/core/utils/toast_manager.dart';

class ResponseHelper {
  static void onSuccess({String? message, String? title}) {
    ToastManager.showSuccess(message ?? '', title: title ?? "Success");
  }

  static void onFailure({String? message, String? title}) {
    ToastManager.showError(message ?? '', title: title ?? "Failure");
  }

  static void onNetworkFailure({
    NetworkExceptions? networkException,
    String? title,
  }) {
    onFailure(
      message: NetworkExceptions.getErrorMessage(networkException),
      title: title,
    );
  }
}
