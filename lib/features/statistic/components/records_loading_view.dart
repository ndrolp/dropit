import 'package:flutter/material.dart';

class RecordsLoadingView extends StatelessWidget {
  const RecordsLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(20),
      children: const [
        _LoadingBlock(width: 164, height: 28, radius: 8),
        SizedBox(height: 8),
        _LoadingBlock(width: 248, height: 16, radius: 6),
        SizedBox(height: 24),
        _LoadingBlock(height: 132),
        SizedBox(height: 24),
        _LoadingBlock(height: 148),
        SizedBox(height: 24),
        _LoadingBlock(height: 226),
        SizedBox(height: 24),
        _LoadingBlock(height: 120),
        SizedBox(height: 24),
        _LoadingBlock(height: 344),
      ],
    );
  }
}

class _LoadingBlock extends StatelessWidget {
  const _LoadingBlock({
    this.width = double.infinity,
    required this.height,
    this.radius = 20,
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
