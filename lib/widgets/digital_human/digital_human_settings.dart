import 'package:anx_reader/models/digital_human.dart';
import 'package:anx_reader/providers/digital_human.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:icons_plus/icons_plus.dart';

class DigitalHumanSettings extends ConsumerWidget {
  const DigitalHumanSettings({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final config = ref.watch(digitalHumanConfigProvider);
    final visible = ref.watch(digitalHumanVisibleProvider);

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('数字人陪伴'),
            Switch(
              value: visible,
              onChanged: (value) {
                ref.read(digitalHumanVisibleProvider.notifier).state = value;
              },
            ),
          ],
        ),
        if (visible)
          Column(
            children: [
              const SizedBox(height: 16),
              ListTile(
                leading: const Icon(EvaIcons.person),
                title: const Text('数字人名称'),
                subtitle: Text(config.name),
                trailing: const Icon(EvaIcons.chevron_right),
                onTap: () => _showNameDialog(context, ref),
              ),
              ListTile(
                leading: const Icon(EvaIcons.palette),
                title: const Text('形象风格'),
                subtitle: Text(_getAvatarTypeName(config.avatarType)),
                trailing: const Icon(EvaIcons.chevron_right),
                onTap: () => _showAvatarTypeDialog(context, ref),
              ),
              ListTile(
                leading: const Icon(EvaIcons.mic),
                title: const Text('语音类型'),
                subtitle: Text(config.voiceType == 'female' ? '女声' : '男声'),
                trailing: const Icon(EvaIcons.chevron_right),
                onTap: () => _showVoiceTypeDialog(context, ref),
              ),
              ListTile(
                leading: const Icon(EvaIcons.clock),
                title: const Text('互动频率'),
                subtitle: Text(_getInteractionFrequencyLabel(config.interactionFrequency)),
                trailing: Slider(
                  value: config.interactionFrequency,
                  min: 0.1,
                  max: 1.0,
                  onChanged: (value) {
                    ref.read(digitalHumanConfigProvider.notifier).state =
                        config.copyWith(interactionFrequency: value);
                  },
                ),
              ),
            ],
          ),
      ],
    );
  }

  String _getAvatarTypeName(String type) {
    switch (type) {
      case 'anime':
        return '二次元风格';
      case 'realistic':
        return '写实风格';
      case 'minimal':
        return '简约风格';
      default:
        return '二次元风格';
    }
  }

  String _getInteractionFrequencyLabel(double frequency) {
    if (frequency < 0.3) {
      return '低调';
    } else if (frequency < 0.6) {
      return '适中';
    } else if (frequency < 0.8) {
      return '活跃';
    } else {
      return '非常活跃';
    }
  }

  void _showNameDialog(BuildContext context, WidgetRef ref) {
    final config = ref.read(digitalHumanConfigProvider);
    final controller = TextEditingController(text: config.name);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('设置数字人名称'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(hintText: '输入名称'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('取消'),
          ),
          TextButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                ref.read(digitalHumanConfigProvider.notifier).state =
                    config.copyWith(name: controller.text.trim());
              }
              Navigator.pop(context);
            },
            child: const Text('确定'),
          ),
        ],
      ),
    );
  }

  void _showAvatarTypeDialog(BuildContext context, WidgetRef ref) {
    final config = ref.read(digitalHumanConfigProvider);
    final types = [
      {'value': 'anime', 'label': '二次元风格'},
      {'value': 'realistic', 'label': '写实风格'},
      {'value': 'minimal', 'label': '简约风格'},
    ];

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('选择形象风格'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: types.map((type) {
            return ListTile(
              title: Text(type['label']!),
              trailing: config.avatarType == type['value']
                  ? const Icon(Icons.check)
                  : null,
              onTap: () {
                ref.read(digitalHumanConfigProvider.notifier).state =
                    config.copyWith(avatarType: type['value']!);
                Navigator.pop(context);
              },
            );
          }).toList(),
        ),
      ),
    );
  }

  void _showVoiceTypeDialog(BuildContext context, WidgetRef ref) {
    final config = ref.read(digitalHumanConfigProvider);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('选择语音类型'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text('女声'),
              trailing: config.voiceType == 'female' ? const Icon(Icons.check) : null,
              onTap: () {
                ref.read(digitalHumanConfigProvider.notifier).state =
                    config.copyWith(voiceType: 'female');
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: const Text('男声'),
              trailing: config.voiceType == 'male' ? const Icon(Icons.check) : null,
              onTap: () {
                ref.read(digitalHumanConfigProvider.notifier).state =
                    config.copyWith(voiceType: 'male');
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}