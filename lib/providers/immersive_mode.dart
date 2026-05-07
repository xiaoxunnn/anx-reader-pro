import 'package:anx_reader/enums/immersive_mode.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final immersiveModeProvider = StateProvider<ImmersiveMode>((ref) {
  return ImmersiveMode.minimal;
});

final immersiveModeEnabledProvider = StateProvider<bool>((ref) {
  return false;
});