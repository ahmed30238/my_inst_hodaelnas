import 'package:eazifly/presentation/controller/create_test_from_begininng/createtestfrombeginning_cubit.dart';
import 'package:eazifly/presentation/controller/create_test_from_begininng/createtestfrombeginning_state.dart';
import 'package:eazifly/presentation/controller/programs/programs_cubit.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_begininng/question_specifications_screen/question_specifications_screen.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_begininng/widgets/questions_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CreateTestFromBegininng extends StatefulWidget {
  const CreateTestFromBegininng({
    super.key,
  });

  @override
  State<CreateTestFromBegininng> createState() =>
      _CreateTestFromBegininngState();
}

class _CreateTestFromBegininngState extends State<CreateTestFromBegininng> {
  @override
  void initState() {
    ProgramsCubit.get(context).getPrograms();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var cubit = CreateTestFromBeginningCubit.get(context);
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: BlocBuilder<CreateTestFromBeginningCubit,
            CreatetestfrombeginningState>(
          builder: (context, state) => cubit.appBars(context)[cubit.pageIndex],
        ),
      ),
      body: PageView.builder(
        itemCount: createTestPageViewScreens.length,
        onPageChanged: (value) {
          cubit.pageChanged(value);
        },
        controller: cubit.pageController,
        itemBuilder: (context, index) => createTestPageViewScreens[index],
      ),
    );
  }
}

var createTestPageViewScreens = [
  const QuestionsListItem(),
  const QuestionSpecificationsScreen(),
];




