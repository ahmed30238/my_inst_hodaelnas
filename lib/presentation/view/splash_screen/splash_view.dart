import 'package:eazifly/core/fire_base_helper/firebase_notifiction.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/network/handle_token.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/controller/chats/chats_cubit.dart';
import 'package:eazifly/presentation/controller/home_notification/home_notification_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );

    _controller.forward();

    Future.delayed(const Duration(seconds: 1), () {
      final String token = TokenUtil.getTokenFromMemory();
      if (token.isEmpty) {
        Navigator.pushNamedAndRemoveUntil(
          context,
          RoutePaths.loginPath,
          (route) => false,
        );
      } else {
        Navigator.pushReplacementNamed(
          context,
          RoutePaths.layoutPath,
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  bool init = true;
  @override
  void didChangeDependencies() {
    if (init) {
      Future.delayed(
        const Duration(
          milliseconds: 200,
        ),
        () {
          var notificationCubit = HomeNotificationCubit.get(context);
          var chatCubit = ChatsCubit.get(context);
          NotificationService.instance.setCubit(notificationCubit);
          NotificationService.instance.setChatsCubit(chatCubit);
        },
      );
    }
    init = false;
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MainColors.background,
      body: Center(
        child: ScaleTransition(
          scale: _animation,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                MyImages.appLogo,
                width: 150.w,
                height: 150.h,
              ),
              SizedBox(height: 20.h),
              const Text(
                'هدى للناس',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
