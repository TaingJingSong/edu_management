import 'package:edu_management/register.dart';
import 'package:flutter/material.dart';

class CoreViewModel extends ChangeNotifier 
  with 
    LoadingControllerMixin
  {

  bool _busy = false;
  bool get busy => _busy;
  bool _disposed = false;

  bool get disposed => _disposed;

  CoreViewModel() {
    bindLoader(GlobalOverlay.instance.showLoader, GlobalOverlay.instance.hideLoader);
    initModel();
  }

  void setBusy(bool value, {bool useOverlayLoader = false}) {
    _busy = value;
    notifyListeners();

    // Optional: automatically connect busy state to overlay
    if (useOverlayLoader) {
      if (value) {
        showLoader();
      } else {
        hideLoader();
      }
    }
  }

  /// Initialize model, only for initial setup, like late variables, not for heavy tasks
  void initModel() {}
  void onDispose() {}

  @override
  void dispose() {
    Logger.log(name: '$runtimeType', 'Disposed');
    _disposed = true;
    super.dispose();
  }

  @override
  void notifyListeners() {
    if (!_disposed) {
      super.notifyListeners();
    }
  }
}
