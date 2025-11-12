import 'package:almas_lab6/bloc/auth_bloc.dart';
import 'package:almas_lab6/bloc/main_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RegisterPage extends StatelessWidget {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context){
    return BlocListener<AuthBloc, AuthState>(
      listener:(context, state){
          if(state is AuthSuccess){
            Navigator.pushReplacement( 
              context,
              MaterialPageRoute(builder: (_) => MainPage()),
            );

          }
          else if (state is AuthFailure){
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error)),
            );
          }
      },
      child: Scaffold(
        appBar: AppBar(title: Text('Register')),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TextField(controller: emailController, decoration:InputDecoration(label: TextField())),
              TextField(controller: passwordController, decoration:InputDecoration(label: TextField())),
              SizedBox(height: 20),
            ] 
          )
        ))
    );
  }
}