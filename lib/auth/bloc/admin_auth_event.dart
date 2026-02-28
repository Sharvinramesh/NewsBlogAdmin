part of 'admin_auth_bloc.dart';

@immutable
sealed class AdminAuthEvent {}

class AdminLoginEvent extends AdminAuthEvent{
  final String email;
  final String password;

  AdminLoginEvent({required this.email, required this.password});
}

class AdminLogoutEvent extends AdminAuthEvent{}
