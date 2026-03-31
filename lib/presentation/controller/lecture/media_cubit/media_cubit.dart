import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'media_state.dart';

class MediaCubit extends Cubit<MediaState> {
  MediaCubit() : super(MediaInitial());

  static MediaCubit get(BuildContext context) =>
      BlocProvider.of<MediaCubit>(context);

  void initialize() {
    emit(MediaLoadedState());
  }

  void reset() {
    emit(MediaInitial());
  }
}