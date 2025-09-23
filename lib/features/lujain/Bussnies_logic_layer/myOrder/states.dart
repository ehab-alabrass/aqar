abstract class OrderState {}

class InitialState extends OrderState{}

class ChangeIndexBarState extends OrderState{}

class LoadMyOrdersState extends OrderState{}

class SuccessLoadMyOrdersState extends OrderState{}

class ErrorLoadMyOrdersState extends OrderState{}

class ReFreashState extends OrderState{}

class moveToSecondaryOrdersCategoriesState extends OrderState{}

class moveToOrdersScreenState extends OrderState{}

