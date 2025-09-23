import 'package:aqar/features/lujain/Bussnies_logic_layer/deleteEnableDisable/states.dart';
import 'package:aqar/features/lujain/data_layer/models/deleteEnableDisable/deleteEnableDisable_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../constants/letters.dart';
import '../../data_layer/repositories/deleteEnableDisable.dart';

class DeleteEnableDisableCubit extends Cubit<DeleteEnableDisableState> {
  DeleteEnableDisableCubit() : super(InitialState());

  static DeleteEnableDisableCubit get(context) => BlocProvider.of(context);

  DeleteEnableDisableClass deleteEnableDisable = DeleteEnableDisableClass();
  DeleteEnableDisableModel? deleteEnableDisableModel;

  //My Service
  void deleteMyService(int index) async {
    try {
      print("1--------------");
      emit(LoadState());
      final deleteenabledisable =
          await deleteEnableDisable.DeleteMyService(index);
      print("2-----------");
      print(deleteenabledisable.toString());
      deleteEnableDisableModel =
          DeleteEnableDisableModel.fromJson(deleteenabledisable);
      print("3------------");
      print(deleteEnableDisableModel!.msg);
      emit(SuccessDeleteState(deleteEnableDisableModel!));
    } catch (e) {
      print(e.toString());
      emit(ErrorDeleteState(e.toString()));
    }
  }

  void disableMyService(int index) async {
    try {
      print("1--------------");
      emit(LoadState());
      final deleteenabledisable =
          await deleteEnableDisable.DisableMySrvice(index);
      print("2-----------");
      print(deleteenabledisable.toString());
      deleteEnableDisableModel =
          DeleteEnableDisableModel.fromJson(deleteenabledisable);
      print("3------------");
      print(deleteEnableDisableModel!.msg);
      emit(SuccessDisableState(deleteEnableDisableModel!));
    } catch (e) {
      print(e.toString());
      emit(ErrorDisableState(e.toString()));
    }
  }

  void enableMyService(int index) async {
    try {
      print("1--------------");
      emit(LoadState());
      final deleteenabledisable =
          await deleteEnableDisable.EnableMyService(index);
      print("2-----------");
      print(deleteenabledisable.toString());
      deleteEnableDisableModel =
          DeleteEnableDisableModel.fromJson(deleteenabledisable);
      print("3------------");
      print(deleteEnableDisableModel!.msg);
      emit(SuccessEnableState(deleteEnableDisableModel!));
    } catch (e) {
      print(e.toString());
      emit(ErrorEnableState(e.toString()));
    }
  }

  //My Orders
  void deleteAddServiceCategoriesOrder(int index) async {
    try {
      print("1--------------");
      emit(LoadState());
      final deleteenabledisable =
          await deleteEnableDisable.DeleteMyService(index);
      print("2-----------");
      print(deleteenabledisable.toString());
      deleteEnableDisableModel =
          DeleteEnableDisableModel.fromJson(deleteenabledisable);
      print("3------------");
      print(deleteEnableDisableModel!.msg);
      emit(SuccessDeleteState(deleteEnableDisableModel!));
    } catch (e) {
      print(e.toString());
      emit(ErrorDeleteState(e.toString()));
    }
  }

//   void editeAddServiceCategoriesOrder({
//     required int id,
//     String ?desicription,
//     String ?name,
// }) async{
//     try{
//       print("1--------------");
//       emit(LoadState());
//       final deleteenabledisable = await deleteEnableDisable.EditeAddServiceCategoriesOrder(
//           id:id,
//           description:desicription,
//           name:name);
//       print("2-----------");
//       print(deleteenabledisable.toString());
//       deleteEnableDisableModel = DeleteEnableDisableModel.fromJson(deleteenabledisable);
//       print("3------------");
//       print(deleteEnableDisableModel!.msg);
//       emit(SuccessEditeState(deleteEnableDisableModel!));
//     }catch (e) {
//       print(e.toString());
//       emit(ErrorEditeState(e.toString()));
//     }
//   }

  void deleteMyOrder({
    required int type_publication_id,
    required int request_id,
  }) async {
    try {
      print("1--------------");
      emit(LoadState());
      final deleteenabledisable = await deleteEnableDisable.DeleteMyOrder(
          type_publication_id: type_publication_id, request_id: request_id);
      print("2-----------");
      print(deleteenabledisable.toString());
      deleteEnableDisableModel =
          DeleteEnableDisableModel.fromJson(deleteenabledisable);
      print("3------------");
      print(deleteEnableDisableModel!.msg);
      emit(SuccessDeleteState(deleteEnableDisableModel!));
    } catch (e) {
      print(e.toString());
      emit(ErrorDeleteState(e.toString()));
    }
  }

  //My Property
  void deleteMyProperty(int index) async {
    try {
      print("1--------------");
      emit(LoadState());
      final deleteenabledisable =
          await deleteEnableDisable.DeleteMyProperty(index);
      print("2-----------");
      print(deleteenabledisable.toString());
      deleteEnableDisableModel =
          DeleteEnableDisableModel.fromJson(deleteenabledisable);
      print("3------------");
      print(deleteEnableDisableModel!.msg);
      emit(SuccessDeleteState(deleteEnableDisableModel!));
    } catch (e) {
      print(e.toString());
      emit(ErrorDeleteState(e.toString()));
    }
  }

  void disableMyProperty(int index) async {
    try {
      print("1--------------");
      emit(LoadState());
      final deleteenabledisable =
          await deleteEnableDisable.DisableMyProperty(index);
      print("2-----------");
      print(deleteenabledisable.toString());
      deleteEnableDisableModel =
          DeleteEnableDisableModel.fromJson(deleteenabledisable);
      print("3------------");
      print(deleteEnableDisableModel!.msg);
      emit(SuccessDisableState(deleteEnableDisableModel!));
    } catch (e) {
      print(e.toString());
      emit(ErrorDisableState(e.toString()));
    }
  }

  void enableMyProperty(int index) async {
    try {
      print("1--------------");
      emit(LoadState());
      final deleteenabledisable =
          await deleteEnableDisable.EnableMyProperty(index);
      print("2-----------");
      print(deleteenabledisable.toString());
      deleteEnableDisableModel =
          DeleteEnableDisableModel.fromJson(deleteenabledisable);
      print("3------------");
      print(deleteEnableDisableModel!.msg);
      emit(SuccessEnableState(deleteEnableDisableModel!));
    } catch (e) {
      print(e.toString());
      emit(ErrorEnableState(e.toString()));
    }
  }
}
