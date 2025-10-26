
import 'package:equatable/equatable.dart';
import 'package:flutter_app/model/login_model.dart';

import '../../model/GetAllConsultantsModel.dart';

abstract class GetAllPostState extends Equatable{
  List<Object?> get props => [];
}
class GetAllPostSInitialState extends GetAllPostState{}

class GetAllPostSLoadingState extends GetAllPostState{}

class GetAllPostSuccessState extends GetAllPostState{
  // final List<GetAllConsultantsModel> Consultants;
  // GetAllConsultantsSuccessState(this.Consultants);
  // List<Object?> get props => [Consultants];
}

class  GetAllPostErrorState extends GetAllPostState{
  final String error;
  GetAllPostErrorState(this.error);
}


class GetAllConsultantsSpecialityChanged extends GetAllPostState{}
