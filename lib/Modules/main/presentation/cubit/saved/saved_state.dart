// part of 'saved_cubit.dart';

// @immutable
// sealed class SavedState {}

// final class SavedInitial extends SavedState {}
part of 'saved_cubit.dart';

@immutable
sealed class SavedState {}

final class SavedInitial extends SavedState {}

final class SavedLoading extends SavedState {}

final class SavedLoaded extends SavedState {
  final List<ProductEntite> products;

  SavedLoaded({required this.products});
}

final class SavedError extends SavedState {
  final String message;

  SavedError({required this.message});
}
