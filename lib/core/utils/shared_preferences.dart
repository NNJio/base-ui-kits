// ignore_for_file: avoid_print

import 'package:flutter_riverpod/legacy.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'provider/provider.dart';
// (Import provider ที่เราสร้างไว้สำหรับ DI)

//
// 1. (นี่คือ "Global Provider" ที่คุณต้องการ)
//
final prefsVM = StateNotifierProvider<SettingsPref, SettingsState>((ref) {
  // 1a. "ฉีด" (Inject) SharedPreferences (ตัวจริง) เข้าไป
  final pref = ref.read(sharedPreferencesProvider);
  return SettingsPref(pref);
});

//
// 2. (นี่คือ State Model ของ Settings)
//
class SettingsState {
  final bool nightmode;

  const SettingsState({this.nightmode = false});

  SettingsState copyWith({bool? nightmode}) {
    return SettingsState(nightmode: nightmode ?? this.nightmode);
  }
}

//
// 3. (นี่คือ "VM เล็ก" หรือ Service ที่จัดการ Settings)
//
class SettingsPref extends StateNotifier<SettingsState> {
  final SharedPreferences _prefs;

  // 3a. รับ SharedPreferences และโหลดค่าเริ่มต้น
  SettingsPref(this._prefs) : super(_initState(_prefs));

  // 3b. โหลดค่าจาก Storage ตอนเริ่ม
  static SettingsState _initState(SharedPreferences prefs) {
    return SettingsState(nightmode: prefs.getBool('nightmode') ?? false);
  }

  // 3c. เมธอดสำหรับ Toggle + บันทึก (แยก Logic ไว้ที่นี่)
  void toggleNightMode() {
    final newValue = !state.nightmode;
    _prefs.setBool('nightmode', newValue); // บันทึก
    state = state.copyWith(nightmode: newValue); // อัปเดต State (ให้ UI ที่ watch อยู่ Rebuild)
  }
}
