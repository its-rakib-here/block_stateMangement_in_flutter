abstract class AuthState {}

class AuthInitialState extends AuthState{}

class LoadingState extends AuthState{}

class SuccessState extends AuthState{}

class FailureState extends AuthState{
  String msg;

  FailureState(this.msg);

}

class AuthLoadingState extends AuthState{}

