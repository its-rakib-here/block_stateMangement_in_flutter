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

      body: BlocConsumer<AuthBloc, AuthState>(
        builder: (context, state) {
          if (state is AuthLoadingState) {
            return Center(child: CircularProgressIndicator());
          }

          return SizedBox();
        },
        listener: (context, state) {
          if (state is FailureState) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text("Login Failed")));
          }
        },
        // child: Text("data"),
      ),

      bottomSheet: ElevatedButton(
        onPressed: () {
          context.read<AuthBloc>().add(LoginEvent("123", "abc@gmail.com"));
        },
        child: Text("start Login "),
      ),
    );
  }
}
