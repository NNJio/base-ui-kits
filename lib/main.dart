import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:google_fonts/google_fonts.dart';

import 'core/constants/colors.dart';
import 'features/home/view/home.dart';

late final SharedPreferences sharedPreferences;
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  sharedPreferences = await SharedPreferences.getInstance();
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, _) => MaterialApp(
        theme: ThemeData(
          colorScheme: ColorScheme.light(primary: ColorConstants.themeColor, secondary: ColorConstants.backgroundColorTheme),
          // textTheme: ThemeData.light().textTheme.apply(fontFamily: 'RSU'),
          textTheme: GoogleFonts.kanitTextTheme(Theme.of(context).textTheme),
        ),
        debugShowCheckedModeBanner: false,
        title: 'Base UI Kit',
        home: const MyHomePage(title: 'Flutter Demo Home Page'),
      ),
    );
  }
}
