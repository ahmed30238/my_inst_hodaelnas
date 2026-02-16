import 'dart:developer';

import 'package:eazifly/core/enums/week_days_enum.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/schedule/working_schedule_cubit.dart';
import 'package:eazifly/presentation/controller/schedule/working_schedule_state.dart';
import 'package:eazifly/presentation/view/working_schedule/edit_work_hours/widget/adding_icon_container.dart';
import 'package:eazifly/presentation/view/working_schedule/edit_work_hours/widget/functions.dart';
import 'package:eazifly/presentation/view/working_schedule/edit_work_hours/widget/overlap.dart';
import 'package:eazifly/presentation/view/working_schedule/widget/schedule_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class AnimatedEditionItem extends StatefulWidget {
  final bool? freeDay;
  final String? day;
  final int dayIndex;
  final int index;

  const AnimatedEditionItem({
    super.key = const Key("0"),
    this.freeDay = false,
    this.day,
    required this.dayIndex,
    required this.index,
  });

  @override
  State<AnimatedEditionItem> createState() => _AnimatedEditionItemState();
}

class _AnimatedEditionItemState extends State<AnimatedEditionItem>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    // Initialize animation controller
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    // Fade animation
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );

    // Slide animation from left
    _slideAnimation =
        Tween<Offset>(begin: const Offset(-0.1, 0), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: Curves.easeOutCubic,
          ),
        );

    // Start animation with stagger effect
    Future.delayed(Duration(milliseconds: widget.index * 80), () {
      if (mounted) {
        _animationController.forward();
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!;
    var cubit = WorkingScheduleCubit.get(context);

    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: Container(
          width: widget.freeDay! ? 260.w : 343.w,
          constraints: BoxConstraints(minHeight: 42.h),
          child: BlocBuilder<WorkingScheduleCubit, WorkingScheduleState>(
            builder: (context, state) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      // Day name with scale animation
                      _AnimatedDayName(
                        day: widget.day ?? "",
                        isFreeDay: widget.freeDay!,
                      ),
                      15.pw,

                      // Time slots or "No dates" text
                      !widget.freeDay!
                          ? Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: List.generate(
                                cubit
                                    .dayAppointmentList[widget.dayIndex]
                                    .length,
                                (index) {
                                  final currentAppointment =
                                      cubit.dayAppointmentList[widget
                                          .dayIndex][index];

                                  return cubit
                                      .dayAppointmentList[widget.dayIndex]
                                      .map((e) {
                                        bool hasOverLap =
                                            TimeSlotValidator.hasOverlap(
                                              currentIndex: index,
                                              existingAppointments:
                                                  cubit
                                                      .dayAppointmentList[widget
                                                      .dayIndex],
                                              newStartTime: e.startTime ?? "",
                                              newEndTime: e.endTime ?? "",
                                            );
                                        cubit.updateOverLap(hasOverLap);
                                        log(
                                          WeekDaysEnum
                                              .values[widget.dayIndex]
                                              .requestValue,
                                        );

                                        // Animated Schedule Row
                                        return _AnimatedScheduleRow(
                                          key: ValueKey(
                                            'slot_${widget.dayIndex}_$index',
                                          ),
                                          scheduleRow: ScheduleRow(
                                            overlapValidation: hasOverLap,
                                            isValid: timeDiffValidation(
                                              startTime:
                                                  currentAppointment
                                                      .startTime ??
                                                  "",
                                              endTime:
                                                  currentAppointment.endTime ??
                                                  "",
                                            ),
                                            index: index,
                                            isEditable: true,
                                            startTime:
                                                "${currentAppointment.startTime}",
                                            endTime: currentAppointment.endTime,
                                            onEndTimeTap: () {
                                              onEndSlotTapped(
                                                context: context,
                                                cubit: cubit,
                                                dayIndex: widget.dayIndex,
                                                index: index,
                                              );
                                            },
                                            onStartTap: () {
                                              onStartSlotTapped(
                                                context: context,
                                                cubit: cubit,
                                                index: index,
                                                dayIndex: widget.dayIndex,
                                              );
                                            },
                                            dayIndex: widget.dayIndex,
                                          ),
                                          delay: index * 50,
                                        );
                                      })
                                      .toList()[index];
                                },
                              ),
                            )
                          : _AnimatedNoDatesText(text: lang.noDates),
                    ],
                  ),

                  15.pw,

                  // Adding icon with bounce animation
                  _AnimatedAddButton(
                    isFreeDay: widget.freeDay!,
                    onTap: () {
                      cubit.fillDayList(
                        widget.dayIndex,
                        widget.index,
                        context,
                        isEditable: true,
                      );
                      cubit.fillAvailability();
                    },
                    dayIndex: widget.dayIndex,
                    index: widget.index,
                    cubit: cubit,
                  ),

                  15.pw,

                  // Copy icon with hover effect
                  if (!widget.freeDay!)
                    _AnimatedCopyButton(
                      onTap: () {
                        // TODO: Implement copy functionality
                      },
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// Animated Day Name Widget
// =============================================================================
class _AnimatedDayName extends StatefulWidget {
  final String day;
  final bool isFreeDay;

  const _AnimatedDayName({required this.day, required this.isFreeDay});

  @override
  State<_AnimatedDayName> createState() => _AnimatedDayNameState();
}

class _AnimatedDayNameState extends State<_AnimatedDayName>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));

    Future.delayed(const Duration(milliseconds: 100), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: Padding(
        padding: EdgeInsets.only(top: widget.isFreeDay ? 0 : 10.h),
        child: SizedBox(
          width: 50.w,
          child: Text(
            widget.day,
            style: MainTextStyle.boldTextStyle(
              fontSize: 15,
              color: MainColors.onSecondary,
            ),
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// Animated Schedule Row Widget
// =============================================================================
class _AnimatedScheduleRow extends StatefulWidget {
  final ScheduleRow scheduleRow;
  final int delay;

  const _AnimatedScheduleRow({
    super.key,
    required this.scheduleRow,
    this.delay = 0,
  });

  @override
  State<_AnimatedScheduleRow> createState() => _AnimatedScheduleRowState();
}

class _AnimatedScheduleRowState extends State<_AnimatedScheduleRow>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _scaleAnimation = Tween<double>(
      begin: 0.9,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));

    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) _controller.forward();
    });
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
      child: ScaleTransition(scale: _scaleAnimation, child: widget.scheduleRow),
    );
  }
}

// =============================================================================
// Animated "No Dates" Text
// =============================================================================
class _AnimatedNoDatesText extends StatefulWidget {
  final String text;

  const _AnimatedNoDatesText({required this.text});

  @override
  State<_AnimatedNoDatesText> createState() => _AnimatedNoDatesTextState();
}

class _AnimatedNoDatesTextState extends State<_AnimatedNoDatesText>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(
      begin: 0.95,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _pulseAnimation,
      child: Text(
        widget.text,
        style: MainTextStyle.boldTextStyle(
          fontSize: 14,
          color: MainColors.primary,
        ),
      ),
    );
  }
}

// =============================================================================
// Animated Add Button
// =============================================================================
class _AnimatedAddButton extends StatefulWidget {
  final VoidCallback onTap;
  final bool isFreeDay;
  final int dayIndex;
  final int index;
  final WorkingScheduleCubit cubit;

  const _AnimatedAddButton({
    required this.onTap,
    required this.isFreeDay,
    required this.dayIndex,
    required this.index,
    required this.cubit,
  });

  @override
  State<_AnimatedAddButton> createState() => _AnimatedAddButtonState();
}

class _AnimatedAddButtonState extends State<_AnimatedAddButton>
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

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.85,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    _rotationAnimation = Tween<double>(
      begin: 0.0,
      end: 0.25,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTap() {
    _controller.forward().then((_) {
      _controller.reverse();
    });
    widget.onTap();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: widget.isFreeDay ? 0 : 10.h),
      child: GestureDetector(
        onTapDown: (_) => _controller.forward(),
        onTapUp: (_) => _controller.reverse(),
        onTapCancel: () => _controller.reverse(),
        onTap: _handleTap,
        child: ScaleTransition(
          scale: _scaleAnimation,
          child: RotationTransition(
            turns: _rotationAnimation,
            child: AddingIconContainer(
              onTap: () {
                widget.cubit.fillDayList(
                  widget.dayIndex,
                  widget.index,
                  context,
                  isEditable: true,
                );
                widget.cubit.fillAvailability();
              },
            ),
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// Animated Copy Button
// =============================================================================
class _AnimatedCopyButton extends StatefulWidget {
  final VoidCallback onTap;

  const _AnimatedCopyButton({required this.onTap});

  @override
  State<_AnimatedCopyButton> createState() => _AnimatedCopyButtonState();
}

class _AnimatedCopyButtonState extends State<_AnimatedCopyButton>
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

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.9,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 10.h),
      child: GestureDetector(
        onTapDown: (_) => _controller.forward(),
        onTapUp: (_) => _controller.reverse(),
        onTapCancel: () => _controller.reverse(),
        onTap: widget.onTap,
        child: ScaleTransition(
          scale: _scaleAnimation,
          child: SvgPicture.asset(MyImages.copyDocument),
        ),
      ),
    );
  }
}

// Helper function (same as before)
bool timeDiffValidation({required String startTime, required String endTime}) {
  String timeString = startTime;
  List<String> parts = timeString.split(':');
  String e = endTime;
  List<String> eParts = e.split(':');
  DateTime start = DateTime(
    DateTime.now().year,
    DateTime.now().month,
    DateTime.now().day,
    int.parse(parts[0]),
    int.parse(parts[1]),
  );
  DateTime end = DateTime(
    DateTime.now().year,
    DateTime.now().month,
    DateTime.now().day,
    int.parse(eParts[0]),
    int.parse(eParts[1]),
  );

  return end.isAfter(start);
}
