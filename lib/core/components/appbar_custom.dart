// ignore_for_file: unused_element_parameter

import 'package:base_ui_kit/core/utils/shared_preferences.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/enums.dart';
import 'label.dart';

/// Class สำหรับสร้าง AppBar ในรูปแบบต่างๆ (สไตล์ CustomDialog)
class AppBarCustom {
  /// Method ที่ 1: (Default)
  ///
  /// AppBar พร้อม Title (Label)
  static PreferredSizeWidget defaultAppBar({
    Key? key,
    required String title,
    bool centerTitle = true,
    List<Widget>? actions,
    PreferredSizeWidget? bottom,
    bool automaticallyImplyLeading = true,
  }) {
    // Return Widget จริง (_AppBarBase)
    // โดยส่ง 'Label' เข้าไปเป็น titleWidget
    return _AppBarBase(
      key: key,
      titleWidget: Label(
        title,
        styleKey: StyleKey.headline6,
        fontWeight: FontWeight.bold,
        // (Label ของเราจะจัดการสี Dark/Light Mode เอง)
      ),
      centerTitle: centerTitle,
      actions: actions,
      bottom: bottom,
      automaticallyImplyLeading: automaticallyImplyLeading,
    );
  }

  /// Method ที่ 2: (Search)
  ///
  /// AppBar พร้อมช่องค้นหา
  static PreferredSizeWidget searchAppBar({
    Key? key,
    required TextEditingController controller,
    String hintText = 'ค้นหา...',
    ValueChanged<String>? onSubmitted,
    List<Widget>? actions,
    PreferredSizeWidget? bottom,
  }) {
    // Return Widget จริง (_AppBarBase)
    // โดยส่ง 'TextField' เข้าไปเป็น titleWidget
    return _AppBarBase(
      key: key,
      titleWidget: Container(
        height: 40.h,
        decoration: BoxDecoration(
          color: Colors.white, // (สไตล์ Search Bar ของเรา)
          borderRadius: BorderRadius.circular(24.r),
          boxShadow: [BoxShadow(color: Colors.black.withAlpha((0.08 * 255).round()), blurRadius: 8.r, offset: const Offset(0, 2))],
        ),
        child: TextField(
          controller: controller,
          onSubmitted: onSubmitted,
          textInputAction: TextInputAction.search,
          decoration: InputDecoration(
            hintText: hintText,
            prefixIcon: Icon(Icons.search, color: Colors.grey.shade500, size: 20.sp),
            border: InputBorder.none,
            isDense: true,
            contentPadding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 4.w),
          ),
        ),
      ),
      centerTitle: false, // Search bar ไม่ควรอยู่ตรงกลาง
      actions: actions,
      bottom: bottom,
      automaticallyImplyLeading: false, // Search bar มักจะไม่มีปุ่ม Back
    );
  }
}

// --- (Widget AppBar จริง ซ่อนไว้) ---
// (ตัวนี้เป็น ConsumerWidget เพื่อ watch 'nightmode' จาก VM)
// ---
class _AppBarBase extends ConsumerWidget implements PreferredSizeWidget {
  final Widget titleWidget; // (Title ที่ยืดหยุ่น)
  final bool centerTitle;
  final bool automaticallyImplyLeading;
  final List<Widget>? actions;
  final double? toolbarHeight;
  final PreferredSizeWidget? bottom;

  const _AppBarBase({
    super.key,
    required this.titleWidget,
    required this.centerTitle,
    required this.automaticallyImplyLeading,
    this.actions,
    this.toolbarHeight,
    this.bottom,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    //
    // นี่คือจุดที่เรา 'watch' VM (ตามที่คุณต้องการ)
    //
    final prefs = ref.watch(prefsVM);
    final isDark = prefs.nightmode;

    final Color iconColor = isDark ? Colors.white : Colors.black;

    return AppBar(
      backgroundColor: Colors.transparent, // (ปรับ BG ตาม isDark ได้ถ้าต้องการ)
      elevation: 0,
      foregroundColor: iconColor, // (สีปุ่ม Back, Menu)
      title: titleWidget, // (แสดง Title ที่ส่งเข้ามา)
      centerTitle: centerTitle,
      automaticallyImplyLeading: automaticallyImplyLeading,
      actions: actions,
      toolbarHeight: toolbarHeight,
      bottom: bottom,
    );
  }

  // (ส่วนบังคับของ PreferredSizeWidget)
  @override
  Size get preferredSize {
    final double height = toolbarHeight ?? kToolbarHeight;
    final double bottomHeight = bottom?.preferredSize.height ?? 0.0;
    return Size.fromHeight(height + bottomHeight);
  }
}
