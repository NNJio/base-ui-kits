import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../main.dart';

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  return sharedPreferences;
});
