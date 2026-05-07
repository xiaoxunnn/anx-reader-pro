import 'package:flutter/foundation.dart';

enum DigitalHumanEmotion {
  happy,
  sad,
  thinking,
  surprised,
  neutral,
  excited,
  tired,
}

enum DigitalHumanAction {
  idle,
  talking,
  listening,
  reading,
  waving,
}

class DigitalHumanConfig {
  final String id;
  final String name;
  final String avatarType;
  final String voiceType;
  final String backgroundColor;
  final bool autoShow;
  final double interactionFrequency;

  DigitalHumanConfig({
    required this.id,
    required this.name,
    this.avatarType = 'anime',
    this.voiceType = 'female',
    this.backgroundColor = 'transparent',
    this.autoShow = true,
    this.interactionFrequency = 0.5,
  });

  DigitalHumanConfig copyWith({
    String? id,
    String? name,
    String? avatarType,
    String? voiceType,
    String? backgroundColor,
    bool? autoShow,
    double? interactionFrequency,
  }) {
    return DigitalHumanConfig(
      id: id ?? this.id,
      name: name ?? this.name,
      avatarType: avatarType ?? this.avatarType,
      voiceType: voiceType ?? this.voiceType,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      autoShow: autoShow ?? this.autoShow,
      interactionFrequency: interactionFrequency ?? this.interactionFrequency,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'avatarType': avatarType,
      'voiceType': voiceType,
      'backgroundColor': backgroundColor,
      'autoShow': autoShow,
      'interactionFrequency': interactionFrequency,
    };
  }

  factory DigitalHumanConfig.fromJson(Map<String, dynamic> json) {
    return DigitalHumanConfig(
      id: json['id'] as String,
      name: json['name'] as String,
      avatarType: json['avatarType'] as String? ?? 'anime',
      voiceType: json['voiceType'] as String? ?? 'female',
      backgroundColor: json['backgroundColor'] as String? ?? 'transparent',
      autoShow: json['autoShow'] as bool? ?? true,
      interactionFrequency: json['interactionFrequency'] as double? ?? 0.5,
    );
  }
}

class DigitalHumanMessage {
  final String id;
  final String content;
  final DigitalHumanEmotion emotion;
  final DateTime timestamp;
  final bool isUser;

  DigitalHumanMessage({
    required this.id,
    required this.content,
    this.emotion = DigitalHumanEmotion.neutral,
    required this.timestamp,
    required this.isUser,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'content': content,
      'emotion': emotion.name,
      'timestamp': timestamp.millisecondsSinceEpoch,
      'isUser': isUser,
    };
  }

  factory DigitalHumanMessage.fromJson(Map<String, dynamic> json) {
    return DigitalHumanMessage(
      id: json['id'] as String,
      content: json['content'] as String,
      emotion: DigitalHumanEmotion.values.firstWhere(
        (e) => e.name == json['emotion'],
        orElse: () => DigitalHumanEmotion.neutral,
      ),
      timestamp: DateTime.fromMillisecondsSinceEpoch(json['timestamp'] as int),
      isUser: json['isUser'] as bool,
    );
  }
}