import 'package:flutter_bloc/flutter_bloc.dart';

import '../helpers/shared_pref_helper.dart';
import 'app_theme_enum.dart';

class AppThemeCubit extends Cubit<AppThemeEnum> {
  AppThemeCubit({AppThemeEnum initialTheme = AppThemeEnum.light})
    : super(initialTheme);

  Future<void> loadSavedTheme() async {
    final saved = await SharedPrefHelper.getString(SharedPrefHelper.themeKey);
    if (saved == 'dark') emit(AppThemeEnum.dark);
  }

  void toggleTheme() {
    changeTheme(
      state == AppThemeEnum.light ? AppThemeEnum.dark : AppThemeEnum.light,
    );
  }

  void changeTheme(AppThemeEnum theme) {
    emit(theme);
    SharedPrefHelper.setData(
      SharedPrefHelper.themeKey,
      theme == AppThemeEnum.dark ? 'dark' : 'light',
    );
  }
}
