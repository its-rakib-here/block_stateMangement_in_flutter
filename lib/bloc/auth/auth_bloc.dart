import 'package:bloc/bloc.dart';
import 'package:bloc_state_management/bloc/auth/auth_event.dart';
import 'package:bloc_state_management/bloc/auth/auth_state.dart';

class AuthBloc extends Bloc<AuthEvent,AuthState> {
  AuthBloc():super(AuthInitialState()){


    on<LoginEvent>((event,emit) async {

      emit(AuthLoadingState());

      await Future.delayed(Duration(seconds: 3));

      String email=event.email;
      String pass=event.password;

      if(email == 'abc@gmail.com' && pass == '1234')
        {
          emit(SuccessState());
        }
      else
        {
          emit(FailureState("Invalid email or password"));
        }


    });

}


}