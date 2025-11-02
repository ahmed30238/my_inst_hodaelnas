import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/controller/hosts/hosts_cubit.dart';
import 'package:eazifly/presentation/controller/hosts/hosts_state.dart';
import 'package:eazifly/presentation/view/add_new_hosts_view/widgets/hosts_section.dart';
import 'package:eazifly/presentation/view/add_new_hosts_view/widgets/link_section.dart';
import 'package:eazifly/presentation/view/add_new_hosts_view/widgets/submit_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddNewHost extends StatefulWidget {
  const AddNewHost({super.key});

  @override
  State<AddNewHost> createState() => _AddNewHostState();
}

class _AddNewHostState extends State<AddNewHost> {
  @override
  void initState() {
    super.initState();

    context.read<HostsCubit>().showAllHosts();
    context.read<HostsCubit>().initLinkListener();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MainColors.background,
      appBar: CustomAppBar(
        mainTitle: "إضافة مضيف جديد",
        leadingText: "رجوع",
        onLeadinTap: () => back(context),
        isCenterTitle: true,
      ),
      body: BlocConsumer<HostsCubit, HostsState>(
        listener: (context, state) {
          if (state is AddInstructorNewHostsSuccessState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('تم إضافة الـ host بنجاح!'),
                backgroundColor: MainColors.success,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
                behavior: SnackBarBehavior.floating,
              ),
            );
            Navigator.pop(context);
          } else if (state is AddInstructorNewHostsErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage),
                backgroundColor: MainColors.error,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
                behavior: SnackBarBehavior.floating,
              ),
            );
          }
        },
        builder: (context, state) {
          final cubit = context.read<HostsCubit>();

          return Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      HostsSection(cubit: cubit, state: state),
                      SizedBox(height: 24.h),
                      LinkSection(cubit: cubit),
                      SizedBox(height: 100.h),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
      bottomNavigationBar: SubmitButton(),
    );
  }
}
