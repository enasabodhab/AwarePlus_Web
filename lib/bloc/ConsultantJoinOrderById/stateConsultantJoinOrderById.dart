
import 'package:flutter_app/model/login_model.dart';

abstract class ConsultantJoinOrderByIdState{}
class ConsultantJoinOrderByIdInitialState extends ConsultantJoinOrderByIdState{}

class ConsultantJoinOrderByIdLoadingState extends ConsultantJoinOrderByIdState{}

class ConsultantJoinOrderByIdSuccessState extends ConsultantJoinOrderByIdState{

}

class ConsultantJoinOrderByIdErrorState extends ConsultantJoinOrderByIdState{
  final String error;
  ConsultantJoinOrderByIdErrorState(this.error);
}

