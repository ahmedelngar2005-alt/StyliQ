import 'package:flutter_bloc/flutter_bloc.dart';

/// EN / العربية toggle shown in the StyliQ top bar.
/// Switches directionality and localized strings across all screens.
class LocaleCubit extends Cubit<bool> {
  LocaleCubit() : super(false); // false = English (LTR), true = Arabic (RTL)

  bool get isArabic => state;
  void toggle() => emit(!state);
  void setArabic(bool value) {
    if (state != value) emit(value);
  }
}
