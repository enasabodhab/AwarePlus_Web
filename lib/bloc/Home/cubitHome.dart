import 'package:flutter_app/bloc/Home/stateHome.dart';
import 'package:flutter_app/model/GetAllConsultantJoinOrdersModel.dart';
import 'package:flutter_app/model/GetAllCoursesinDashboardModel.dart';
import 'package:flutter_app/model/get_admim_by_id_model.dart';
import 'package:flutter_app/model/get_all_admin_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../model/ConsultantJoinOrderByIDModel.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitialState());

  static HomeCubit get(context) => BlocProvider.of(context);
  GetAllAdminModel getAllAdminModel = GetAllAdminModel();
  GetAllConsultantJoinOrdersModel getAllConsultantJoinOrdersModel = GetAllConsultantJoinOrdersModel();
  // GetAllCoursesinDashboardModel getAllCoursesinDashboardModel = GetAllCoursesinDashboardModel();
void ConsultantJoinOrder(){}
  void GetAllAdmin(){}
  void  GetAllConsultantJoinOrders(){}
  void   GetAllCoursesinDashboard(){}

// Initialize here
}