import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/controller/settings/accountdata_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileImageWidget extends StatelessWidget {
  final String image;
  final bool? isEditable;
  final double? width;
  final double? height;
  final double? borderWidth;
  final Color? borderColor;
  const ProfileImageWidget({
    super.key,
    required this.image,
    this.isEditable = true,
    this.height,
    this.borderColor,
    this.borderWidth,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    AccountdataCubit cubit = AccountdataCubit.get(context);
    return Stack(
      fit: StackFit.loose,
      children: [
        Align(
          alignment: Alignment.bottomCenter,
          child: BlocBuilder(
            bloc: cubit,
            builder: (context, state) => Container(
              clipBehavior: Clip.antiAliasWithSaveLayer,
              height: height ?? 100.h,
              width: width ?? 100.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: borderColor ?? MainColors.blueTextColor,
                  width: borderWidth ?? 3.w,
                ),
                image: DecorationImage(
                  fit: BoxFit.cover,
                  image: cubit.profileImage != null
                      ? FileImage(
                          cubit.profileImage!,
                        )
                      : AssetImage(
                          image,
                        ),
                ),
              ),
            ),
          ),
        ),
        isEditable!
            ? Positioned(
                bottom: 0,
                right: 127.w,
                child: InkWell(
                  onTap: () {
                    cubit.pickProfileImageFroGallery();
                  },
                  child: CircleAvatar(
                    backgroundColor: MainColors.blueTextColor,
                    radius: 15.r,
                    child: Icon(
                      Icons.edit_calendar_rounded,
                      size: 20.r,
                      color: Colors.white,
                    ),
                  ),
                ),
              )
            : 0.ph,
      ],
    );
  }
}
