import 'package:anx_reader/enums/immersive_mode.dart';
import 'package:anx_reader/providers/immersive_mode.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ImmersiveModeSelector extends ConsumerWidget {
  const ImmersiveModeSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final immersiveEnabled = ref.watch(immersiveModeEnabledProvider);
    final immersiveMode = ref.watch(immersiveModeProvider);

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('沉浸式阅读'),
            Switch(
              value: immersiveEnabled,
              onChanged: (value) {
                ref.read(immersiveModeEnabledProvider.notifier).state = value;
              },
            ),
          ],
        ),
        if (immersiveEnabled)
          Column(
            children: [
              const SizedBox(height: 16),
              const Text(
                '选择环境模式',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              GridView.builder(
                shrinkWrap: true,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1.2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemCount: ImmersiveMode.values.length,
                itemBuilder: (context, index) {
                  final mode = ImmersiveMode.values[index];
                  final isSelected = immersiveMode == mode;

                  return GestureDetector(
                    onTap: () {
                      ref.read(immersiveModeProvider.notifier).state = mode;
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Theme.of(context).colorScheme.primaryContainer
                            : Theme.of(context).colorScheme.surfaceContainer,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isSelected
                              ? Theme.of(context).colorScheme.primary
                              : Colors.transparent,
                          width: 2,
                        ),
                      ),
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        children: [
                          Text(
                            mode.icon,
                            style: const TextStyle(fontSize: 28),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            mode.name,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            mode.description,
                            style: TextStyle(
                              fontSize: 10,
                              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
      ],
    );
  }
}