import 'package:flutter_bloc/flutter_bloc.dart';

/// EN / العربية toggle shown in the StyliQ top bar.
/// Mock scope: switches directionality and the localized strings
/// provided per screen; teammates extend the string maps.
class LocaleCubit extends Cubit<bool> {
  LocaleCubit() : super(false); // false = English (LTR), true = Arabic (RTL)

  bool get isArabic => state;
  void toggle() => emit(!state);
}
