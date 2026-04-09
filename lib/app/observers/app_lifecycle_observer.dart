import 'package:flutter/material.dart';

class AppLifecycleObserver extends WidgetsBindingObserver {
  AppLifecycleObserver({
    this.onResumed,
    this.onPaused,
    this.onDetached,
  });

  final VoidCallback? onResumed;
  final VoidCallback? onPaused;
  final VoidCallback? onDetached;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        onResumed?.call();
      case AppLifecycleState.paused:
        onPaused?.call();
      case AppLifecycleState.detached:
        onDetached?.call();
      default:
        break;
    }
  }
}
