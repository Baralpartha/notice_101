import 'package:flutter/material.dart';
import 'package:notice_101/core/theme/theme_context.dart';

class NoticeSkeletonList extends StatefulWidget {
  const NoticeSkeletonList({super.key});

  @override
  State<NoticeSkeletonList> createState() => _NoticeSkeletonListState();
}

class _NoticeSkeletonListState extends State<NoticeSkeletonList>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool reduceMotion = MediaQuery.of(context).disableAnimations;
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      padding: context.spacing.screenPadding,
      itemCount: 5,
      itemBuilder: (BuildContext context, int index) {
        return Padding(
          padding: context.spacing.cardGap,
          child: _SkeletonCard(controller: reduceMotion ? null : _controller),
        );
      },
    );
  }
}

class _SkeletonCard extends StatelessWidget {
  const _SkeletonCard({required this.controller});
  final AnimationController? controller;

  @override
  Widget build(BuildContext context) {
    final Color base = context.colorScheme.surfaceContainerHighest;
    final Color highlight = context.colorScheme.surfaceContainerHigh;
    Widget block({double? width, required double height, double radius = 6}) {
      Widget box(Color color) => Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(radius),
        ),
      );
      if (controller == null) return box(base);
      return AnimatedBuilder(
        animation: controller!,
        builder: (BuildContext context, Widget? child) {
          final double t = controller!.value;
          return box(Color.lerp(base, highlight, t)!);
        },
      );
    }

    return Container(
      padding: context.spacing.cardPadding,
      decoration: BoxDecoration(
        color: context.colorScheme.surface,
        borderRadius: context.radius.medium,
        border: Border.all(color: context.colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              block(width: 10, height: 10, radius: 99),
              SizedBox(width: context.spacing.xs),
              Expanded(child: block(height: 16)),
              SizedBox(width: context.spacing.sm),
              block(width: 42, height: 20, radius: 99),
            ],
          ),
          SizedBox(height: context.spacing.sm),
          Row(
            children: <Widget>[
              block(width: 64, height: 14, radius: 99),
              SizedBox(width: context.spacing.xs),
              block(width: 52, height: 12),
            ],
          ),
          SizedBox(height: context.spacing.sm),
          block(height: 12),
          SizedBox(height: context.spacing.xs),
          block(width: 220, height: 12),
        ],
      ),
    );
  }
}
