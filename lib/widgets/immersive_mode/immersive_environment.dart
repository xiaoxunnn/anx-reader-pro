import 'package:anx_reader/enums/immersive_mode.dart';
import 'package:flutter/material.dart';

class ImmersiveEnvironment extends StatelessWidget {
  final ImmersiveMode mode;
  final Widget child;

  const ImmersiveEnvironment({
    super.key,
    required this.mode,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        _buildBackground(),
        child,
      ],
    );
  }

  Widget _buildBackground() {
    switch (mode) {
      case ImmersiveMode.forest:
        return _forestBackground();
      case ImmersiveMode.cafe:
        return _cafeBackground();
      case ImmersiveMode.study:
        return _studyBackground();
      case ImmersiveMode.starlight:
        return _starlightBackground();
      case ImmersiveMode.ocean:
        return _oceanBackground();
      case ImmersiveMode.minimal:
      default:
        return _minimalBackground();
    }
  }

  Widget _forestBackground() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF1a3a2a),
            Color(0xFF0d2818),
            Color(0xFF061a0f),
          ],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            left: 0,
            bottom: 0,
            width: 200,
            height: 300,
            child: Opacity(
              opacity: 0.3,
              child: Image.asset(
                'assets/images/bgimg/bg1.jpg',
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            right: 0,
            bottom: 0,
            width: 150,
            height: 250,
            child: Opacity(
              opacity: 0.2,
              child: Image.asset(
                'assets/images/bgimg/bg2.jpg',
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _cafeBackground() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF4a3728),
            Color(0xFF2d1f15),
            Color(0xFF1a120a),
          ],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 100,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black12,
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _studyBackground() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF2c3e50),
            Color(0xFF1a252f),
            Color(0xFF0d151f),
          ],
        ),
      ),
    );
  }

  Widget _starlightBackground() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF0a0a1a),
            Color(0xFF050510),
            Color(0xFF020205),
          ],
        ),
      ),
      child: Stack(
        children: List.generate(30, (index) {
          return Positioned(
            left: (index * 37) % 100,
            top: (index * 23) % 100,
            child: Container(
              width: (index % 3) + 1,
              height: (index % 3) + 1,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _oceanBackground() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF0a1a2a),
            Color(0xFF051020),
            Color(0xFF020810),
          ],
        ),
      ),
    );
  }

  Widget _minimalBackground() {
    return Container(
      color: Colors.black,
    );
  }
}