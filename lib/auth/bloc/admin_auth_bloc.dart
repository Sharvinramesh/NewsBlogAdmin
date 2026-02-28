import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'admin_auth_event.dart';
part 'admin_auth_state.dart';

class AdminAuthBloc extends Bloc<AdminAuthEvent, AdminAuthState> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  AdminAuthBloc() : super(AdminAuthInitial()) {
    on<AdminLoginEvent>(_adminLoginEvent);
    on<AdminLogoutEvent>(_adminLogoutEvent);
  }

  FutureOr<void> _adminLoginEvent(
    AdminLoginEvent event,
    Emitter<AdminAuthState> emit,
  ) async {
    emit(AdminAuthLoading());
    const String fixedAdminEmail = "admin@gmail.com";
    if (event.email != fixedAdminEmail) {
      emit(AdminAuthError(error: "Only admin can access this account"));
      return;
    }
    try {
      await _auth.signInWithEmailAndPassword(
        email: event.email,
        password: event.password,
      );
      emit(AdminAuthSuccess(message: "Admin Login Successful"));
    } catch (e) {
      emit(AdminAuthError(error: e.toString()));
    }
  }

  

  FutureOr<void> _adminLogoutEvent(AdminLogoutEvent event, Emitter<AdminAuthState> emit)async{
    await _auth.signOut();
    emit(AdminAuthInitial());
  }
}
