
abstract class GetAllConsultantJoinOrderState{}
class GetAllConsultantJoinOrderInitialState extends GetAllConsultantJoinOrderState{}

class GetAllConsultantJoinOrderLodingState extends GetAllConsultantJoinOrderState{}

class GetAllConsultantJoinOrderSuccessState extends GetAllConsultantJoinOrderState{

}

class GetAllConsultantJoinOrderErrorState extends GetAllConsultantJoinOrderState{
  final String error;
  GetAllConsultantJoinOrderErrorState(this.error);
}

