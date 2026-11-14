import 'package:WinWin/Modules/auth/domain/entities/user_entitie.dart';

sealed class UserState {}

final class UserInitial extends UserState {}

final class UserLoading extends UserState {}

final class UserSuccess extends UserState {
  final SellerEntitiy user;

  UserSuccess({required this.user});
}

final class UserEmpty extends UserState {}

final class UserError extends UserState {
  final String error;

  UserError({required this.error});
}
