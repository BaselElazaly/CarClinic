import 'package:bloc/bloc.dart';
import 'package:cars_project/shared/cubit/states.dart';

class AppCubit extends Cubit<AppStates>{
  AppCubit() : super(AppInitialStates()) {

  }
}