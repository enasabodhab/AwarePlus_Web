
import 'package:flutter_app/model/login_model.dart';

abstract class StateGetCourseByIdState{}
class StateGetCourseByIdInitialState extends StateGetCourseByIdState{}

class StateGetCourseByIdLoadingState extends StateGetCourseByIdState{}

class StateGetCourseByIdSuccessState extends StateGetCourseByIdState{

}

class StateGetCourseByIdErrorState extends StateGetCourseByIdState{
  final String error;
  StateGetCourseByIdErrorState(this.error);
}

