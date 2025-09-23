import 'package:aqar/features/lujain/Bussnies_logic_layer/specialPurchaseRequests/states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data_layer/models/specialPurchaseRequests/sendRequest_model.dart';
import '../../data_layer/models/specialPurchaseRequests/specialPurchaseRequests_model.dart';
import '../../data_layer/repositories/specialPurchaseRequests.dart';

class SpecialPurchaseRequestsCubit extends Cubit<SpecialPurchaseRequestsState> {
  SpecialPurchaseRequestsCubit() : super(InitialState());

  static SpecialPurchaseRequestsCubit get(context) => BlocProvider.of(context);

  SpecialPurchaseRequestsClass specialPurchaseRequestsClass =
      SpecialPurchaseRequestsClass();
  SpecialPurchaseRequestsModel? specialPurchaseRequestsModel;

  void getSpecialPurchaseRequests() async {
    try {
      print("1--------------");
      emit(LoadSpecialPurchaseRequestsState());
      final specialPurchaseRequests =
          await specialPurchaseRequestsClass.getSpecialPurchaseRequests();
      print("2-----------");
      print(specialPurchaseRequests);
      specialPurchaseRequestsModel =
          SpecialPurchaseRequestsModel.fromJson(specialPurchaseRequests);
      print("3------------");
      print(specialPurchaseRequestsModel);
      emit(SuccessLoadSpecialPurchaseRequestsState());
    } catch (e) {
      print(e.toString());
      emit(ErrorLoadSpecialPurchaseRequestsState());
    }
  }

  SendRequestModel? sendRequestModel;

  void sendRequests(
      {required String serialNumber,
      required int typePublication_id,
      required int property_id,
      String? description,
      required String mobile}) async {
    try {
      print("1--------------");
      emit(LoadSendRequestState());
      print(description);
      print(mobile);

      // print(specialPurchaseRequestsModel!.data);
      // print(specialPurchaseRequestsModel!.data[index].typePublication.id);
      // print(specialPurchaseRequestsModel!.data[index].serialNumber);

      final specialPurchaseRequests =
          await specialPurchaseRequestsClass.sendRequest(
        // specialPurchaseRequestsModel!.data[index].id,
        // specialPurchaseRequestsModel!.data[index].typePublication.id,
        // specialPurchaseRequestsModel!.data[index].serialNumber,
        property_id,
        typePublication_id,
        serialNumber,
        description!,
        mobile,
      );
      print("2-----------");
      // print(specialPurchaseRequests);
      sendRequestModel = SendRequestModel.fromJson(specialPurchaseRequests);
      print("3------------");
      print(specialPurchaseRequestsModel);
      emit(SuccessSendRequestState(sendRequestModel!));
    } catch (e) {
      print(e.toString());
      emit(ErrorSendRequestState(e.toString()));
    }
  }
}
