import 'dart:developer';

import 'package:eazifly/core/base_usecase/base_usecase.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/domain/entities/activities/get_activity_by_id_entity.dart';
import 'package:eazifly/domain/entities/activities/get_all_activity_folder_entity.dart';
import 'package:eazifly/domain/entities/activities/get_allactivities_entity.dart';
import 'package:eazifly/domain/entities/activities/get_folder_by_id_entity.dart';
import 'package:eazifly/domain/entities/activities/word_wall/get_all_word_wall.dart';
import 'package:eazifly/domain/entities/activities/word_wall/get_word_wall_by_id_entiy.dart';
import 'package:eazifly/domain/use_cases/activities/get_activity_by_id_usecase.dart';
import 'package:eazifly/domain/use_cases/activities/get_all_activities_usecase.dart';
import 'package:eazifly/domain/use_cases/activities/get_all_activity_folders_usecase.dart';
import 'package:eazifly/domain/use_cases/activities/get_folder_by_id_usecase.dart';
import 'package:eazifly/domain/use_cases/activities/word_wall/get_all_word_wall_usecase.dart';
import 'package:eazifly/domain/use_cases/activities/word_wall/get_word_wall_by_id_usecase.dart';
import 'package:eazifly/domain/use_cases/get_games_usecase.dart';
import 'package:eazifly/presentation/controller/activities/activities_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ActivitiesCubit extends Cubit<ActivitiesState> {
  ActivitiesCubit({
    required this.getAllActivityFoldersUseCase,
    required this.getAllActivitiesUseCase,
    required this.getFolderByIdUseCase,
    required this.getActivityByIdUseCase,
    required this.getWordWallByIdUseCase,
    required this.getAllWordWallUseCase,
  }) : super(ActivitiesInitial());

  GetAllActivityFoldersUseCase getAllActivityFoldersUseCase;

  GetAllActivitiesUseCase getAllActivitiesUseCase;
  GetFolderByIdUsecase getFolderByIdUseCase;
  GetActivityByIdUseCase getActivityByIdUseCase;

  // Get All Activity Folders
  bool getAllActivityFoldersLoader = false;
  GetAllActivityFoldersEntity? getAllActivityFoldersEntity;

  // Future<void> getAllActivityFolders({required BuildContext context}) async {
  //   log("Fetching all activity folders...");
  //   getAllActivityFoldersLoader = true;
  //   emit(GetAllActivityFoldersLoadingState());

  //   final result = await getAllActivityFoldersUseCase.call(
  //     parameter: NoParameter(),
  //   );

  //   result.fold(
  //     (failure) {
  //       getAllActivityFoldersLoader = false;
  //       delightfulToast(message: failure.message, context: context);
  //       emit(GetAllActivityFoldersErrorState(failure.message));
  //     },
  //     (data) {
  //       getAllActivityFoldersLoader = false;
  //       getAllActivityFoldersEntity = data;
  //       emit(GetAllActivityFoldersSuccessState());
  //     },
  //   );
  // }

  // Get Folder By Id
  bool getFolderByIdLoader = false;
  GetFolderByIdEntity? getFolderByIdEntity;

  Future<void> getFolderById({
    required int folderId,
    required BuildContext context,
  }) async {
    getFolderByIdLoader = true;
    emit(GetFolderByIdLoadingState());

    final result = await getFolderByIdUseCase.call(
      parameter: GetFolderByIdParameters(folderId: folderId),
    );

    result.fold(
      (failure) {
        getFolderByIdLoader = false;
        delightfulToast(message: failure.message, context: context);
        emit(GetFolderByIdErrorState(failure.message));
      },
      (data) {
        getFolderByIdLoader = false;
        getFolderByIdEntity = data;
        emit(GetFolderByIdSuccessState());
      },
    );
  }

  // Get All Activities
  bool getAllActivitiesLoader = false;
  GetAllActivitiesEntity? getAllActivitiesEntity;

  Future<void> getAllActivities({
    required int currentPage,
    required int perPage,
    required BuildContext context,
  }) async {
    getAllActivitiesLoader = true;
    emit(GetAllActivitiesLoadingState());

    final result = await getAllActivitiesUseCase.call(
      parameter: PaginationParameters(
        currentPage: currentPage,
        perPage: perPage,
      ),
    );

    result.fold(
      (failure) {
        getAllActivitiesLoader = false;
        delightfulToast(message: failure.message, context: context);
        emit(GetAllActivitiesErrorState(failure.message));
      },
      (data) {
        getAllActivitiesLoader = false;
        getAllActivitiesEntity = data;
        emit(GetAllActivitiesSuccessState());
      },
    );
  }

  // Get Activity By Id
  bool getActivityByIdLoader = false;
  GetActivityByIdEntity? getActivityByIdEntity;

  Future<void> getActivityById({
    required int activityId,
    required BuildContext context,
  }) async {
    getActivityByIdLoader = true;
    emit(GetActivityByIdLoadingState());

    final result = await getActivityByIdUseCase.call(
      parameter: GetActivityByIdParameters(activityId: activityId),
    );

    result.fold(
      (failure) {
        getActivityByIdLoader = false;
        delightfulToast(message: failure.message, context: context);
        emit(GetActivityByIdErrorState(failure.message));
      },
      (data) {
        getActivityByIdLoader = false;
        getActivityByIdEntity = data;
        emit(GetActivityByIdSuccessState());
      },
    );
  }

  // Get Word Wall By Id
  bool getWordWallByIdLoader = false;
  GetWordWallByIdEntity? getWordWallByIdEntity;
  GetWordWallByIdUseCase getWordWallByIdUseCase;

  Future<void> getWordWallById({
    required int wordWallId,
    required BuildContext context,
  }) async {
    getWordWallByIdLoader = true;
    emit(GetWordWallByIdLoadingState());

    final result = await getWordWallByIdUseCase.call(
      parameter: GetWordWallByIdParameters(wordWallId: wordWallId),
    );

    result.fold(
      (failure) {
        getWordWallByIdLoader = false;
        delightfulToast(message: failure.message, context: context);
        emit(GetWordWallByIdErrorState(failure.message));
      },
      (data) {
        getWordWallByIdLoader = false;
        getWordWallByIdEntity = data;
        emit(GetWordWallByIdSuccessState());
      },
    );
  }

  // Get All Word Wall
  bool getAllWordWallLoader = false;
  GetAllWordWallEntity? getAllWordWallEntity;
  GetAllWordWallUseCase getAllWordWallUseCase;

  Future<void> getAllWordWall({
    required int currentPage,
    required int perPage,
    required BuildContext context,
  }) async {
    getAllWordWallLoader = true;
    emit(GetAllWordWallLoadingState());

    final result = await getAllWordWallUseCase.call(
      parameter: PaginationParameters(
        currentPage: currentPage,
        perPage: perPage,
      ),
    );

    result.fold(
      (failure) {
        getAllWordWallLoader = false;
        delightfulToast(message: failure.message, context: context);
        emit(GetAllWordWallErrorState(failure.message));
      },
      (data) {
        getAllWordWallLoader = false;
        getAllWordWallEntity = data;
        emit(GetAllWordWallSuccessState());
      },
    );
  }
}
