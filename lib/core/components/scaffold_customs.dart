import 'package:base_ui_kit/core/utils/shared_preferences.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../constants/colors.dart';

class ScaffoldCustoms extends ConsumerWidget {
  final PreferredSizeWidget? appBar;
  final Widget body;
  final Widget? bottomNavigationBar;
  final Widget? floatingActionButton;
  final FloatingActionButtonLocation? floatingActionButtonLocation;
  final Widget? drawer;
  final Widget? endDrawer;
  final Color? overlayColor; // เผื่อเปลี่ยนสีทับไล่สีบางกรณี

  const ScaffoldCustoms({
    super.key,
    this.appBar,
    required this.body,
    this.bottomNavigationBar,
    this.floatingActionButton,
    this.floatingActionButtonLocation,
    this.drawer,
    this.endDrawer,
    this.overlayColor,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(prefsVM);
    Gradient gradient = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: vm.nightmode
          ? [const Color(0xFF121212), const Color(0xFF1E1E1E), const Color(0xFF2C2C2C), const Color(0xFF3A3A3A)]
          : [ColorConstants.backgroundColorThemeDark, const Color(0xFFFBEBDD), ColorConstants.backgroundColorTheme, Colors.white],
    );

    return Container(
      decoration: BoxDecoration(gradient: gradient),
      child: ColoredBox(
        color: (overlayColor ?? Colors.transparent),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: appBar,
          body: Padding(padding: const EdgeInsets.all(20), child: body),
          bottomNavigationBar: bottomNavigationBar,
          floatingActionButton: floatingActionButton,
          floatingActionButtonLocation: floatingActionButtonLocation,
          drawer: drawer,
          endDrawer: endDrawer,
        ),
      ),
    );
  }
}
