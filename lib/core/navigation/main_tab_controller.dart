import 'package:flutter/foundation.dart';

/// A request to show one tab of the bottom navigation.
///
/// Each request is a new object, so asking for the tab that was requested last time still notifies listeners.
class MainTabRequest {
  const MainTabRequest(this.tabIndex);

  final int tabIndex;
}

/// Lets any screen switch the bottom navigation to another tab (for example "Start shopping" on an empty cart).
class MainTabController {
  MainTabController._();

  static const int homeTab = 0;

  static final ValueNotifier<MainTabRequest?> requests = ValueNotifier<MainTabRequest?>(null);

  static void goTo(int tabIndex) {
    requests.value = MainTabRequest(tabIndex);
  }
}
