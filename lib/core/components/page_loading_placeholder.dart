import 'package:flutter/material.dart';

class PageLoadingPlaceholder extends StatelessWidget {
  const PageLoadingPlaceholder({super.key, this.showHeader = true});

  final bool showHeader;

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      children: [
        if (showHeader) ...[
          const _LoadingBlock(width: 176, height: 28, radius: 8),
          const SizedBox(height: 8),
          const _LoadingBlock(width: 256, height: 16, radius: 6),
          const SizedBox(height: 24),
        ],
        const _LoadingBlock(height: 148),
        const SizedBox(height: 16),
        const _LoadingBlock(height: 112),
        const SizedBox(height: 16),
        const _LoadingBlock(height: 176),
      ],
    );
  }
}

class _LoadingBlock extends StatelessWidget {
  const _LoadingBlock({
    this.width = double.infinity,
    required this.height,
    this.radius = 14,
  });

  final double width;
  final double height;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: SizedBox(width: width, height: height),
    );
  }
}
