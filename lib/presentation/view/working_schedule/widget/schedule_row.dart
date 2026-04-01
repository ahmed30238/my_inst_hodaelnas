import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/schedule/working_schedule_cubit.dart';
import 'package:eazifly/presentation/view/working_schedule/widget/end_time_widget.dart';
import 'package:eazifly/presentation/view/working_schedule/widget/start_time_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// ignore: must_be_immutable
class ScheduleRow extends StatefulWidget {
  final int? dayIndex;
  final int index;
  String? startTime;
  String? endTime;
  final VoidCallback? onStartTap;
  final VoidCallback? onEndTimeTap;
  final bool isEditable;
  final bool isValid;
  final bool overlapValidation;

  ScheduleRow({
    super.key,
    required this.index,
    this.startTime,
    this.endTime,
    this.onStartTap,
    this.onEndTimeTap,
    required this.isEditable,
    this.dayIndex,
    required this.isValid,
    required this.overlapValidation,
  });

  @override
  State<ScheduleRow> createState() => _ScheduleRowState();
}

class _ScheduleRowState extends State<ScheduleRow>
    with SingleTickerProviderStateMixin {
  late AnimationController _shakeController;
  late Animation<double> _shakeAnimation;
  bool _hasShownError = false;

  @override
  void initState() {
    super.initState();

    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _shakeAnimation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: 5.0), weight: 1),
      TweenSequenceItem(tween: Tween(begin: 5.0, end: -5.0), weight: 1),
      TweenSequenceItem(tween: Tween(begin: -5.0, end: 5.0), weight: 1),
      TweenSequenceItem(tween: Tween(begin: 5.0, end: -5.0), weight: 1),
      TweenSequenceItem(tween: Tween(begin: -5.0, end: 0.0), weight: 1),
    ]).animate(
      CurvedAnimation(parent: _shakeController, curve: Curves.easeInOut),
    );
  }

  @override
  void didUpdateWidget(ScheduleRow oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Trigger shake animation when validation fails
    if ((!widget.isValid || widget.overlapValidation) &&
        (oldWidget.isValid || !oldWidget.overlapValidation)) {
      _shakeController.forward(from: 0.0);
      _hasShownError = true;
    } else if (widget.isValid && !widget.overlapValidation && _hasShownError) {
      _hasShownError = false;
    }
  }

  @override
  void dispose() {
    _shakeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var cubit = WorkingScheduleCubit.get(context);
    final lang = context.loc!;
    cubit.updateOverLap(widget.overlapValidation);

    return AnimatedBuilder(
      animation: _shakeAnimation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(_shakeAnimation.value, 0),
          child: child,
        );
      },
      child: Padding(
        padding: EdgeInsets.only(bottom: 8.h),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Animated Start Time Widget
                _AnimatedTimeWidget(
                  child: StartTimeWidget(
                    hasOverlap: widget.overlapValidation,
                    startTime: widget.startTime ?? "",
                    onTap: widget.onStartTap,
                  ),
                ),
                12.pw,

                // Animated Arrow
                _AnimatedArrow(
                  isValid: widget.isValid,
                  hasOverlap: widget.overlapValidation,
                ),

                12.pw,

                // Animated End Time Widget
                _AnimatedTimeWidget(
                  child: EndTimeWidget(
                    hasOverlap: widget.overlapValidation,
                    isValid: widget.isValid,
                    onTap: widget.onEndTimeTap,
                    endTime: "${widget.endTime}",
                  ),
                ),

                10.pw,

                // Animated Delete Button
                if (widget.isEditable)
                  _AnimatedDeleteButton(
                    onTap: () {
                      if (cubit.dayAppointmentList[widget.dayIndex ?? 0].isNotEmpty) {
                        cubit.removeItem(widget.dayIndex ?? 0, widget.index);
                      } else {
                        cubit.changeFreeDayState();
                      }
                    },
                  ),
              ],
            ),

            // Animated Error Messages
            if (!widget.isValid) ...[
              4.ph,
              _AnimatedErrorText(text: lang.endTimeAfterStart),
            ],
            if (widget.overlapValidation) ...[
              4.ph,
              _AnimatedErrorText(text: lang.timeOverlap),
            ],
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// Animated Time Widget
// =============================================================================
class _AnimatedTimeWidget extends StatefulWidget {
  final Widget child;

  const _AnimatedTimeWidget({required this.child});

  @override
  State<_AnimatedTimeWidget> createState() => _AnimatedTimeWidgetState();
}

class _AnimatedTimeWidgetState extends State<_AnimatedTimeWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
    );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => _controller.forward(),
      onExit: (_) => _controller.reverse(),
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: widget.child,
      ),
    );
  }
}

// =============================================================================
// Animated Arrow Between Times
// =============================================================================
class _AnimatedArrow extends StatefulWidget {
  final bool isValid;
  final bool hasOverlap;

  const _AnimatedArrow({
    required this.isValid,
    required this.hasOverlap,
  });

  @override
  State<_AnimatedArrow> createState() => _AnimatedArrowState();
}

class _AnimatedArrowState extends State<_AnimatedArrow>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..repeat(reverse: true);

    _slideAnimation = Tween<double>(begin: -2.0, end: 2.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _slideAnimation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(_slideAnimation.value, 0),
          child: child,
        );
      },
      child: Icon(
        Icons.arrow_forward,
        size: 16.r,
        color: widget.isValid && !widget.hasOverlap
            ? MainColors.onSecondary.withValues(alpha: 0.5)
            : MainColors.error,
      ),
    );
  }
}

// =============================================================================
// Animated Delete Button
// =============================================================================
class _AnimatedDeleteButton extends StatefulWidget {
  final VoidCallback onTap;

  const _AnimatedDeleteButton({required this.onTap});

  @override
  State<_AnimatedDeleteButton> createState() => _AnimatedDeleteButtonState();
}

class _AnimatedDeleteButtonState extends State<_AnimatedDeleteButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _rotationAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.3).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _rotationAnimation = Tween<double>(begin: 0.0, end: 0.25).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTap() {
    _controller.forward().then((_) async {
      await Future.delayed(const Duration(milliseconds: 100));
      if (mounted) {
        _controller.reverse();
        widget.onTap();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 0.h),
      child: MouseRegion(
        onEnter: (_) => _controller.forward(),
        onExit: (_) => _controller.reverse(),
        child: GestureDetector(
          onTap: _handleTap,
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: RotationTransition(
              turns: _rotationAnimation,
              child: Icon(
                Icons.close,
                size: 18.r,
                color: MainColors.error,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// Animated Error Text
// =============================================================================
class _AnimatedErrorText extends StatefulWidget {
  final String text;

  const _AnimatedErrorText({required this.text});

  @override
  State<_AnimatedErrorText> createState() => _AnimatedErrorTextState();
}

class _AnimatedErrorTextState extends State<_AnimatedErrorText>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, -0.5),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: Text(
          widget.text,
          style: MainTextStyle.mediumTextStyle(
            fontSize: 11,
            color: MainColors.error,
          ),
        ),
      ),
    );
  }
}