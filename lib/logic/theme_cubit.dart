import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'theme_state.dart';

class ThemeCubit extends Cubit<ThemeLoaded> {
  ThemeCubit() : super(ThemeLoaded(isDark: false)) {
    loadTheme();
  }

  Future<void> toggleTheme() async {
    final preferences = await SharedPreferences.getInstance();
    final isDark = !state.isDark;

    await preferences.setBool('isDark', isDark);
    emit(ThemeLoaded(isDark: isDark));
  }

  Future<void> loadTheme() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    bool isDark = preferences.getBool('isDark') ?? false;
    emit(ThemeLoaded(isDark: isDark));
  }
}
