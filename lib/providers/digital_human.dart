import 'package:anx_reader/models/digital_human.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

final digitalHumanConfigProvider = StateProvider<DigitalHumanConfig>((ref) {
  return DigitalHumanConfig(
    id: const Uuid().v4(),
    name: '小雅',
    avatarType: 'anime',
    voiceType: 'female',
  );
});

final digitalHumanEmotionProvider = StateProvider<DigitalHumanEmotion>((ref) {
  return DigitalHumanEmotion.neutral;
});

final digitalHumanActionProvider = StateProvider<DigitalHumanAction>((ref) {
  return DigitalHumanAction.idle;
});

final digitalHumanMessagesProvider = StateNotifierProvider<DigitalHumanMessagesNotifier, List<DigitalHumanMessage>>(
  (ref) => DigitalHumanMessagesNotifier(),
);

class DigitalHumanMessagesNotifier extends StateNotifier<List<DigitalHumanMessage>> {
  DigitalHumanMessagesNotifier() : super([]);

  void addMessage(DigitalHumanMessage message) {
    state = [...state, message];
  }

  void addUserMessage(String content) {
    final message = DigitalHumanMessage(
      id: const Uuid().v4(),
      content: content,
      emotion: DigitalHumanEmotion.neutral,
      timestamp: DateTime.now(),
      isUser: true,
    );
    addMessage(message);
  }

  void addAiMessage(String content, {DigitalHumanEmotion emotion = DigitalHumanEmotion.neutral}) {
    final message = DigitalHumanMessage(
      id: const Uuid().v4(),
      content: content,
      emotion: emotion,
      timestamp: DateTime.now(),
      isUser: false,
    );
    addMessage(message);
  }

  void clearMessages() {
    state = [];
  }

  void removeMessage(String id) {
    state = state.where((m) => m.id != id).toList();
  }
});

final digitalHumanVisibleProvider = StateProvider<bool>((ref) {
  return true;
});