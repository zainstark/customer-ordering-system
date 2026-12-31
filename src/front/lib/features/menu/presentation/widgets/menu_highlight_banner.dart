import 'package:flutter/material.dart';
import 'package:frontend/Core/utils/app_assets.dart';
import 'package:frontend/Core/utils/app_dimensions.dart';

class MenuHighlightBanner extends StatelessWidget {
  const MenuHighlightBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 220),
      alignment: Alignment.bottomLeft,
      padding: const EdgeInsets.all(AppDimensions.paddingXl),
      decoration: BoxDecoration(
        color: const Color(0xFF29150E),
        borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
        image: const DecorationImage(
          image: AssetImage(AppAssets.login),
          fit: BoxFit.cover,
          opacity: .62,
        ),
      ),
      child: Text(
        'What are you\ncraving today?',
        style: Theme.of(context).textTheme.headlineLarge?.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.w800,
          shadows: const [Shadow(blurRadius: 12, color: Colors.black)],
        ),
      ),
    );
  }
}
