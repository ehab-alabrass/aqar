abstract class NotificationsStates {}

class InitialState extends NotificationsStates{}
class LoadNotificationsState extends NotificationsStates{}
class SuccessgetNotificationsState extends NotificationsStates{}
class ErrorgetNotificationsState extends NotificationsStates{}




class LoadChangeReadState extends NotificationsStates{}
class SuccessChangeReadState extends NotificationsStates{}
class ErrorChangeReadState extends NotificationsStates{}


class ReFreashState extends NotificationsStates{}

class IsConnectedState extends NotificationsStates{}
class IsNotConnectedState extends NotificationsStates{}

class SetIsNotReadCountState extends NotificationsStates{}