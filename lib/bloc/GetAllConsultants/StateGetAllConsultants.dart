
import 'package:equatable/equatable.dart';
import 'package:flutter_app/model/login_model.dart';

import '../../model/GetAllConsultantsModel.dart';

abstract class GetAllConsultantsState extends Equatable{
  List<Object?> get props => [];
}
class GetAllConsultantsInitialState extends GetAllConsultantsState{}

class GetAllConsultantsLoadingState extends GetAllConsultantsState{}

class GetAllConsultantsSuccessState extends GetAllConsultantsState{
  // final List<GetAllConsultantsModel> Consultants;
  // GetAllConsultantsSuccessState(this.Consultants);
  // List<Object?> get props => [Consultants];
}

class  GetAllConsultantsErrorState extends GetAllConsultantsState{
  final String error;
  GetAllConsultantsErrorState(this.error);
}

class GetAllConsultantsSpecialitySelectedState extends GetAllConsultantsState {
  final int specialityId;

  GetAllConsultantsSpecialitySelectedState(this.specialityId);
}
class GetAllConsultantsSpecialityChanged extends GetAllConsultantsState{}
