import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'add_request_as_order_state.dart';

class AddRequestAsOrderCubit extends Cubit<AddRequestAsOrderState> {
  AddRequestAsOrderCubit() : super(AddRequestAsOrderInitial());
}
