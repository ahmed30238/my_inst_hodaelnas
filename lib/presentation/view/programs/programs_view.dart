import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/component/home_appbar.dart';
import 'package:eazifly/core/component/prefix_search_form_field.dart';
import 'package:eazifly/core/component/suffix_menu_form_field.dart';
import 'package:eazifly/core/component/teacher_program_container.dart';
import 'package:eazifly/core/enums/chat_types.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/presentation/controller/chats/chats_cubit.dart';
import 'package:eazifly/presentation/controller/programs/programs_cubit.dart';
import 'package:eazifly/presentation/view/layout/widgets/container_parent_item.dart';
import 'package:eazifly/presentation/view/layout/widgets/drawer.dart';
import 'package:eazifly/presentation/view/programs/widgets/teacher_program_container_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class ProgramsView extends StatefulWidget {
  const ProgramsView({super.key});

  @override
  State<ProgramsView> createState() => _ProgramsViewState();
}

class _ProgramsViewState extends State<ProgramsView> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    ProgramsCubit.get(context).getPrograms(isFilter: false, context: context);
    ChatsCubit.get(context).getOldChats(specificChatType: ChatTypes.private);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var cubit = ProgramsCubit.get(context);
    final lang = context.loc!;

    return Scaffold(
      key: _scaffoldKey,
      drawer: const CustomDrawer(),
      appBar: MainAppBar(
        rightNoification: false,
        leadingTitle: lang.programs,
        isCentered: true,
        onDrawerTap: () => _scaffoldKey.currentState!.openDrawer(),
        customactions: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 24.w),
            child: InkWell(
              onTap: () =>
                  Navigator.pushNamed(context, RoutePaths.chatsViewPath),
              child: IconsContainer(
                iconWidget: SvgPicture.asset(
                  MyImages.messages,
                  fit: BoxFit.scaleDown,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: [
            16.ph,
            CustomTextFormField(
              hintText: lang.searchHint,
              prefixIconWidget: const PrefixSearchFormField(),
              suffixIconWidget: const SuffixMenuFormField(),
              onChanged: (value) {
                if (cubit.getProgramEntities == null) {
                  return;
                }
                if (value.length >= 3) {
                  cubit.getPrograms(
                    isFilter: true,
                    title: value,
                    context: context,
                  );
                } else {
                  cubit.getPrograms(isFilter: false, context: context);
                }
              },
              controller: cubit.searchController,
            ),
            24.ph,
            Expanded(
              child: BlocBuilder(
                bloc: cubit,
                builder: (context, state) => cubit.getProgramsLoader
                    ? SizedBox(
                        height: 600.h,
                        child: ListView.separated(
                          itemBuilder: (context, index) {
                            return const TeacherProgramContainerShimmer();
                          },
                          itemCount: 4,
                          separatorBuilder: (context, index) => 12.ph,
                        ),
                      )
                    : ListView.separated(
                        itemBuilder: (context, index) {
                          return TeacherProgramContainer(
                            model: cubit.getProgramEntities,
                            index: index,
                            onTap: () async {
                              Navigator.pushNamed(
                                arguments:
                                    cubit.getProgramEntities?.data?[index].id ??
                                    -1,
                                // getProgramEntities?.data?[index].id ?? -1,
                                context,
                                RoutePaths.programDetails,
                              );
                            },
                            width: double.infinity,
                            elevation: 0,
                          );
                        },
                        itemCount: cubit.getProgramEntities?.data?.length ?? 0,
                        separatorBuilder: (context, index) => 12.ph,
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
