
import '../../data_layer/models/specialPurchaseRequests/sendRequest_model.dart';

abstract class SpecialPurchaseRequestsState {}

class InitialState extends SpecialPurchaseRequestsState{}

class LoadSpecialPurchaseRequestsState extends SpecialPurchaseRequestsState{}

class SuccessLoadSpecialPurchaseRequestsState extends SpecialPurchaseRequestsState{}

class ErrorLoadSpecialPurchaseRequestsState extends SpecialPurchaseRequestsState{}


class LoadSendRequestState extends SpecialPurchaseRequestsState{}

class SuccessSendRequestState extends SpecialPurchaseRequestsState{
  SendRequestModel sendRequestModel;
  SuccessSendRequestState(this.sendRequestModel);
}

class ErrorSendRequestState extends SpecialPurchaseRequestsState{
  String error;
  ErrorSendRequestState(this.error);
}

