abstract class AppStates{}

class AppInitialStates extends AppStates{}

class AppBottomNavState extends AppStates{}

class ButtonChangeState extends AppStates{}

class ChangeFilterState extends AppStates{}

class ChangeOrderTabState extends AppStates {}

class ChangeNotificationScreenState extends AppStates {}

class ChangeCenterNotificationScreenState extends AppStates {}

class ChangeButtonStateScreenState extends AppStates {}

class LoginInitial extends AppStates {}

class LoginLoading extends AppStates {}

class LoginSuccess extends AppStates {
  final String accessToken;
  final String refreshToken;
  LoginSuccess(this.accessToken, this.refreshToken);
}

class LoginError extends AppStates {
  final String error;
  LoginError(this.error);
}

class AppErrorCleared extends AppStates {}

