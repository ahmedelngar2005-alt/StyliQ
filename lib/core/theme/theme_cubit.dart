import 'package:flutter_bloc/flutter_bloc.dart';

/// Tracks the active theme index (0 = Minimal Beige, 1 = Cute Pink, …).
/// index 0 = default light. Only index 0 and 1 have full ThemeData built;
/// the rest share the light theme for now — extend as more themes are designed.
class ThemeCubit extends Cubit<int> {
  ThemeCubit() : super(0);

  void setTheme(int index) => emit(index);
}
