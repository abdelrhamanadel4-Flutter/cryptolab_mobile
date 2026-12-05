import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../helpers/shared_pref_helper.dart';

class AppLocaleCubit extends Cubit<Locale> {
  AppLocaleCubit() : super(const Locale('en'));

  Future<void> loadSavedLocale() async {
    final saved = await SharedPrefHelper.getString(
      SharedPrefHelper.languageKey,
    );
    if (saved == 'ar' || saved == 'en') emit(Locale(saved!));
  }

  Future<void> changeLocale(Locale locale) async {
    if (locale.languageCode != 'ar' && locale.languageCode != 'en') return;
    emit(Locale(locale.languageCode));
    await SharedPrefHelper.setData(
      SharedPrefHelper.languageKey,
      locale.languageCode,
    );
  }
}
