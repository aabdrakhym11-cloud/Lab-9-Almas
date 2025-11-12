// TODO: implement event handler

import 'package:almas_lab6/bloc/auth_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository authRepository;
  AuthBloc(this.authRepository) : super(AuthInitial()){
    on<RegisterEvent>(_onRegister);
  }


Future <void> _onRegister(RegisterEvent event, Emitter<AuthState> emit) async{
  emit(AuthLoading());
  try {
    final success = await authRepository.register(
      email: event.email,
      password: event.password,
    );
    if(success){
      emit(AuthSuccess());
    } else {
      emit(AuthFailure("Registration failed"));
    }
  }
  catch (e){
    emit(AuthFailure(e.toString()));
  }
}
}