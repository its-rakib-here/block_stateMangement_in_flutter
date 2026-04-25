import 'package:bloc_state_management/bloc/auth/auth_bloc.dart';
import 'package:bloc_state_management/bloc/auth/auth_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'auth/auth_state.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Bloc State"), backgroundColor: Colors.indigo),

      body: BlocBuilder<AuthBloc, AuthState>(builder: (context, state) {

        if(state is AuthLoadingState )
          {
            return Center(
              child: CircularProgressIndicator(),
            );
          }
        if(state is SuccessState)
          {
            return Center(
              child: Text("Login Sucessfull"),
            );
          }

        if(state is FailureState)
          {
            return Center(
              child: Text(state.msg),
            );
          }

        return SizedBox();

      }),

      bottomSheet: ElevatedButton(
        onPressed: () {
        context.read<AuthBloc>().add(LoginEvent("1234", "abc@gmail.com"));
        },
        child: Text("start Login "),
      ),
    );
  }
}
