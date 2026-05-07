enum ImmersiveMode {
  forest,
  cafe,
  study,
  starlight,
  ocean,
  minimal,
}

extension ImmersiveModeExtension on ImmersiveMode {
  String get name {
    switch (this) {
      case ImmersiveMode.forest:
        return '森林模式';
      case ImmersiveMode.cafe:
        return '咖啡馆模式';
      case ImmersiveMode.study:
        return '书房模式';
      case ImmersiveMode.starlight:
        return '星空模式';
      case ImmersiveMode.ocean:
        return '海洋模式';
      case ImmersiveMode.minimal:
        return '极简模式';
    }
  }

  String get description {
    switch (this) {
      case ImmersiveMode.forest:
        return '置身幽静森林，享受自然阅读';
      case ImmersiveMode.cafe:
        return '温馨咖啡馆，惬意阅读时光';
      case ImmersiveMode.study:
        return '安静书房，专注阅读体验';
      case ImmersiveMode.starlight:
        return '星空璀璨，浪漫阅读氛围';
      case ImmersiveMode.ocean:
        return '深海静谧，心灵放松阅读';
      case ImmersiveMode.minimal:
        return '极简纯净，专注阅读本质';
    }
  }

  String get icon {
    switch (this) {
      case ImmersiveMode.forest:
        return '🌲';
      case ImmersiveMode.cafe:
        return '☕';
      case ImmersiveMode.study:
        return '📚';
      case ImmersiveMode.starlight:
        return '⭐';
      case ImmersiveMode.ocean:
        return '🌊';
      case ImmersiveMode.minimal:
        return '✨';
    }
  }
}