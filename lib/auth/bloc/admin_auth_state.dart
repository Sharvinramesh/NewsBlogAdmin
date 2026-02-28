part of 'admin_auth_bloc.dart';

@immutable
sealed class AdminAuthState {}

final class AdminAuthInitial extends AdminAuthState {}

class AdminAuthLoading extends AdminAuthState{}

class AdminAuthSuccess extends AdminAuthState{
  final String message;

  AdminAuthSuccess({required this.message});
}

class AdminAuthError extends AdminAuthState{
  final String error;

  AdminAuthError({required this.error});
}
