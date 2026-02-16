import 'dart:developer';

import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/home_appbar.dart';
import 'package:eazifly/core/enums/week_days_enum.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/presentation/controller/schedule/working_schedule_cubit.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/separated_widget.dart';
import 'package:eazifly/presentation/view/working_schedule/widget/schedule_day_item.dart';
import 'package:eazifly/presentation/view/working_schedule/widget/schedule_day_item_shimmer.dart';
import 'package:eazifly/presentation/view/working_schedule/widget/schedule_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class WorkingSchedule extends StatefulWidget {
  const WorkingSchedule({super.key});

  @override
  State<WorkingSchedule> createState() => _WorkingScheduleState();
}

class _WorkingScheduleState extends State<WorkingSchedule>
    with RouteAware, TickerProviderStateMixin {
  late final RouteObserver<PageRoute> routeObserver;
  late WorkingScheduleCubit cubit;
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    cubit = context.read<WorkingScheduleCubit>();
    cubit.getAvailability(context);
    super.initState();
    routeObserver = RouteObserver<PageRoute>();

    // Initialize fade animation
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeIn),
    );

    _fadeController.forward();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    if (route is PageRoute) {
      routeObserver.subscribe(this, route);
    }
  }

  @override
  void dispose() {
    routeObserver.unsubscribe(this);
    _fadeController.dispose();
    super.dispose();
  }

  @override
  void didPopNext() {
    if (cubit.dayAppointmentList.isNotEmpty) {
      // Animate when coming back
      _fadeController.reset();
      _fadeController.forward();
      refreshData(context);
    } else {
      log("Empty");
    }
    super.didPopNext();
  }

  void refreshData(BuildContext context) {
    final lang = context.loc!;

    if (cubit.dayAppointmentList.every((day) => day.isEmpty)) {
      log("No data will be sent because the list is empty");
      delightfulToast(message: lang.noChangesMade, context: context);
      return;
    }

    cubit.sendAvailabilityData();
    Future.delayed(const Duration(milliseconds: 500), () async {
      if (!context.mounted) {
        return;
      }
      await cubit.getAvailability(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!;
    var cubit = WorkingScheduleCubit.get(context);

    return Scaffold(
      appBar: CustomAppBar(
        mainTitle: lang.weeklyWorkingHours,
        leadingText: lang.settings,
        isCenterTitle: true,
        customAction: [
          // Animated Edit Button
          _AnimatedEditButton(
            onTap: () {
              cubit.initializeDayAppointmentListFromApi();

              Navigator.pushNamed(context, RoutePaths.editWorkHours)
                  .then((value) {
                if (value == 'تم_الحفظ') {
                  if (!context.mounted) {
                    return;
                  }
                  refreshData(context);
                } else {
                  log("empty");
                }
              });
            },
          ),
        ],
        onLeadinTap: () => Navigator.pop(context),
      ),
      body: BlocBuilder(
        bloc: cubit,
        builder: (context, state) => cubit.getAvailabilityLoading
            ? _buildShimmerList()
            : FadeTransition(
          opacity: _fadeAnimation,
          child: _buildScheduleList(cubit),
        ),
      ),
    );
  }

  Widget _buildShimmerList() {
    return ListView.separated(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 30.h),
      itemBuilder: (context, index) {
        return _AnimatedShimmerItem(index: index);
      },
      separatorBuilder: (context, index) => 10.ph,
      itemCount: 7,
    );
  }

  Widget _buildScheduleList(WorkingScheduleCubit cubit) {
    return ListView.separated(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 30.h),
      itemBuilder: (context, index) {
        final availabilityData = cubit.getAvailablityEntities?.data;

        final daysMap = {
          "Saturday": availabilityData?.saturday,
          "Sunday": availabilityData?.sunday,
          "Monday": availabilityData?.monday,
          "Tuesday": availabilityData?.tuesday,
          "Wednesday": availabilityData?.wednesday,
          "Thursday": availabilityData?.thursday,
          "Friday": availabilityData?.friday,
        };

        final daysList = daysMap.entries.toList();
        final slots = daysList[index].value ?? [];

        return _AnimatedDayItem(
          index: index,
          child: ScheduleDayItem(
            noDates: slots.isEmpty,
            availableDates: List.generate(
              slots.length,
                  (i) => ScheduleRow(
                index: i,
                isEditable: false,
                startTime: slots[i].startTime?.substring(0, 5),
                endTime: slots[i].endTime?.substring(0, 5),
                dayIndex: index,
                isValid: true,
                overlapValidation: false,
              ),
            ),
            dayText: WeekDaysEnum.values[index].title,
            dayIndex: index,
          ),
        );
      },
      separatorBuilder: (context, index) =>
      const SeparatedWidget(verticalPadding: 0),
      itemCount: WeekDaysEnum.values.length,
    );
  }
}

// =============================================================================
// Animated Edit Button
// =============================================================================
class _AnimatedEditButton extends StatefulWidget {
  final VoidCallback onTap;

  const _AnimatedEditButton({required this.onTap});

  @override
  State<_AnimatedEditButton> createState() => _AnimatedEditButtonState();
}

class _AnimatedEditButtonState extends State<_AnimatedEditButton>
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

    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.85).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _rotationAnimation = Tween<double>(begin: 0.0, end: 0.05).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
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
    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) => _controller.reverse(),
      onTapCancel: () => _controller.reverse(),
      onTap: _handleTap,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: RotationTransition(
          turns: _rotationAnimation,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: AppbarIconWidget(
              iconWidget: SvgPicture.asset(
                MyImages.edit,
                fit: BoxFit.scaleDown,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// Animated Shimmer Item with Stagger Effect
// =============================================================================
class _AnimatedShimmerItem extends StatefulWidget {
  final int index;

  const _AnimatedShimmerItem({required this.index});

  @override
  State<_AnimatedShimmerItem> createState() => _AnimatedShimmerItemState();
}

class _AnimatedShimmerItemState extends State<_AnimatedShimmerItem>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );

    // Stagger the animation based on index
    Future.delayed(Duration(milliseconds: widget.index * 60), () {
      if (mounted) {
        _controller.forward();
      }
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
      child: SlideTransition(
        position: _slideAnimation,
        child: const ScheduleDayItemShimmer(),
      ),
    );
  }
}

// =============================================================================
// Animated Day Item with Stagger Effect
// =============================================================================
class _AnimatedDayItem extends StatefulWidget {
  final int index;
  final Widget child;

  const _AnimatedDayItem({
    required this.index,
    required this.child,
  });

  @override
  State<_AnimatedDayItem> createState() => _AnimatedDayItemState();
}

class _AnimatedDayItemState extends State<_AnimatedDayItem>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(-0.1, 0),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );

    _scaleAnimation = Tween<double>(begin: 0.95, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );

    // Stagger based on index
    Future.delayed(Duration(milliseconds: widget.index * 70), () {
      if (mounted) {
        _controller.forward();
      }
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
      child: SlideTransition(
        position: _slideAnimation,
        child: ScaleTransition(
          scale: _scaleAnimation,
          child: widget.child,
        ),
      ),
    );
  }
}