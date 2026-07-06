import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../extensions/size_extensions.dart';

class AppLoader extends StatelessWidget {
  final double size;
  final Color? color;

  const AppLoader({Key? key, this.size = 32.0, this.color}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final responsiveSize = size.r;
    return Center(
      child: SizedBox(
        width: responsiveSize,
        height: responsiveSize,
        child: CircularProgressIndicator(strokeWidth: 3, valueColor: AlwaysStoppedAnimation<Color>(color ?? AppColors.primary)),
      ),
    );
  }
}

class AppSkeleton extends StatefulWidget {
  final double width;
  final double height;
  final double borderRadius;

  const AppSkeleton({Key? key, required this.width, required this.height, this.borderRadius = 8.0}) : super(key: key);

  @override
  State<AppSkeleton> createState() => _AppSkeletonState();
}

class _AppSkeletonState extends State<AppSkeleton> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 1000))..repeat(reverse: true);
    _animation = Tween<double>(begin: 0.3, end: 0.8).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final responsiveWidth = widget.width == double.infinity ? double.infinity : widget.width.w;
    final responsiveHeight = widget.height == double.infinity ? double.infinity : widget.height.h;

    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Opacity(
          opacity: _animation.value,
          child: Container(
            width: responsiveWidth,
            height: responsiveHeight,
            decoration: BoxDecoration(
              color: isDark ? AppColors.surfaceDark.withValues(alpha: 0.8) : AppColors.borderLight,
              borderRadius: BorderRadius.circular(widget.borderRadius.r),
            ),
          ),
        );
      },
    );
  }
}
