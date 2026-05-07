import 'package:anx_reader/models/digital_human.dart';
import 'package:anx_reader/providers/digital_human.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:icons_plus/icons_plus.dart';

class DigitalHumanWidget extends ConsumerStatefulWidget {
  const DigitalHumanWidget({super.key});

  @override
  ConsumerState<DigitalHumanWidget> createState() => _DigitalHumanWidgetState();
}

class _DigitalHumanWidgetState extends ConsumerState<DigitalHumanWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _bounceAnimation;
  bool _isDragging = false;
  Offset _position = const Offset(20, 300);
  double _scale = 1.0;
  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat(reverse: true);
    _bounceAnimation = Tween<double>(begin: 0, end: 5).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Widget _buildEmotionIcon(DigitalHumanEmotion emotion) {
    switch (emotion) {
      case DigitalHumanEmotion.happy:
        return const Icon(EvaIcons.star, color: Colors.yellow, size: 20);
      case DigitalHumanEmotion.sad:
        return const Icon(EvaIcons.moon, color: Colors.blue, size: 20);
      case DigitalHumanEmotion.thinking:
        return const Icon(EvaIcons.alert_circle, color: Colors.grey, size: 20);
      case DigitalHumanEmotion.surprised:
        return const Icon(EvaIcons.arrowhead_up, color: Colors.orange, size: 20);
      case DigitalHumanEmotion.excited:
        return const Icon(EvaIcons.checkmark_circle, color: Colors.yellow, size: 20);
      case DigitalHumanEmotion.tired:
        return const Icon(EvaIcons.clock_outline, color: Colors.purple, size: 20);
      default:
        return const SizedBox();
    }
  }

  Widget _buildActionIndicator(DigitalHumanAction action) {
    switch (action) {
      case DigitalHumanAction.talking:
        return const Icon(EvaIcons.mic, color: Colors.green, size: 16);
      case DigitalHumanAction.listening:
        return const Icon(EvaIcons.headphones, color: Colors.blue, size: 16);
      case DigitalHumanAction.reading:
        return const Icon(EvaIcons.book_open, color: Colors.orange, size: 16);
      case DigitalHumanAction.waving:
        return const Icon(EvaIcons.arrowhead_right, color: Colors.pink, size: 16);
      default:
        return const SizedBox();
    }
  }

  void _handlePanStart(DragStartDetails details) {
    setState(() {
      _isDragging = true;
      _scale = 1.1;
    });
  }

  void _handlePanUpdate(DragUpdateDetails details) {
    if (!_isDragging) return;
    setState(() {
      _position = Offset(
        (_position.dx + details.delta.dx).clamp(0, MediaQuery.of(context).size.width - 100),
        (_position.dy + details.delta.dy).clamp(0, MediaQuery.of(context).size.height - 150),
      );
    });
  }

  void _handlePanEnd(DragEndDetails details) {
    setState(() {
      _isDragging = false;
      _scale = 1.0;
    });
  }

  void _handleTap() {
    setState(() {
      _isExpanded = !_isExpanded;
    });
  }

  @override
  Widget build(BuildContext context) {
    final emotion = ref.watch(digitalHumanEmotionProvider);
    final action = ref.watch(digitalHumanActionProvider);
    final config = ref.watch(digitalHumanConfigProvider);
    final visible = ref.watch(digitalHumanVisibleProvider);

    if (!visible) {
      return const SizedBox();
    }

    return Positioned(
      left: _position.dx,
      top: _position.dy,
      child: GestureDetector(
        onPanStart: _handlePanStart,
        onPanUpdate: _handlePanUpdate,
        onPanEnd: _handlePanEnd,
        onTap: _handleTap,
        child: ScaleTransition(
          scale: Tween<double>(begin: _scale, end: _scale).animate(_animationController),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: _isExpanded ? 280 : 100,
            height: _isExpanded ? 350 : 120,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainer,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: _isExpanded ? _buildExpandedView(config) : _buildCompactView(emotion, action),
          ),
        ),
      ),
    );
  }

  Widget _buildCompactView(DigitalHumanEmotion emotion, DigitalHumanAction action) {
    return Stack(
      children: [
        Align(
          alignment: Alignment.center,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedBuilder(
                animation: _bounceAnimation,
                builder: (context, child) {
                  return Transform.translate(
                    offset: Offset(0, _bounceAnimation.value),
                    child: child,
                  );
                },
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Colors.purple, Colors.pink],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.purple.withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: const Icon(EvaIcons.person, color: Colors.white, size: 32),
                ),
              ),
              const SizedBox(height: 8),
              _buildEmotionIcon(emotion),
            ],
          ),
        ),
        Positioned(
          top: 5,
          right: 5,
          child: _buildActionIndicator(action),
        ),
      ],
    );
  }

  Widget _buildExpandedView(DigitalHumanConfig config) {
    return Column(
      children: [
        Container(
          height: 120,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.purple, Colors.pink],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedBuilder(
                animation: _bounceAnimation,
                builder: (context, child) {
                  return Transform.translate(
                    offset: Offset(0, _bounceAnimation.value),
                    child: child,
                  );
                },
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.white30,
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: const Icon(EvaIcons.person, color: Colors.purple, size: 32),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                config.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surface,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Padding(
                      padding: EdgeInsets.all(8),
                      child: Center(
                        child: Text(
                          '点击开始对话',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 40,
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.surface,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const TextField(
                          decoration: InputDecoration(
                            hintText: '输入消息...',
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(horizontal: 16),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Colors.purple, Colors.pink],
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(EvaIcons.arrowhead_right, color: Colors.white, size: 18),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}