import 'package:equatable/equatable.dart';
import 'package:flutter_app/model/GetAllCoursesinDashboardModel.dart';

abstract class GetAllCoursesinDashboardState extends Equatable {
  List<Object?> get props => [];
}
class GetAllCoursesinDashboardInitialState extends GetAllCoursesinDashboardState{}

class GetAllCoursesinDashboardLodingState extends GetAllCoursesinDashboardState{}

class GetAllCoursesinDashboardSuccessState extends GetAllCoursesinDashboardState{
  final List<GetAllCoursesinDashboardModel> allCourses;
  GetAllCoursesinDashboardSuccessState(this.allCourses);
  List<Object?> get props => [allCourses];
}

class GetAllCoursesinDashboardErrorState extends GetAllCoursesinDashboardState{
  final String error;
  GetAllCoursesinDashboardErrorState(this.error);
}
class SpecialitySelectedState extends GetAllCoursesinDashboardState {
  final int specialityId;

  SpecialitySelectedState(this.specialityId);
}
 class GetAllCoursesinDashboardSpecialityChanged extends GetAllCoursesinDashboardState{}
