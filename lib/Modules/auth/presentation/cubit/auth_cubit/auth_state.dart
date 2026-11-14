part of 'auth_cubit.dart';

@immutable
sealed class AuthState {}

final class AuthInitial extends AuthState {}

final class AuthLoading extends AuthState {}

final class AuthFailer extends AuthState {
  final String? error;

  AuthFailer({this.error});
}

final class AuthSuccess extends AuthState {}
