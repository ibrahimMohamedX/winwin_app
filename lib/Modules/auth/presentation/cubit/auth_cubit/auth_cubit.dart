import 'package:WinWin/Modules/auth/domain/entities/user_entitie.dart';
import 'package:WinWin/Modules/auth/presentation/cubit/user_cubit/user_cubit.dart';
import 'package:WinWin/Modules/main/presentation/cubit/saved/saved_cubit.dart';
import 'package:WinWin/core/helper/response_helper.dart';
import 'package:WinWin/core/routes/app_routes.dart';
import 'package:WinWin/core/routes/navigation_data.dart';
import 'package:WinWin/core/services/cache/cache_helper.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());
  bool signupLoading = false;
  bool loginLoading = false;

  //* signup
  Future<void> Signup(
    BuildContext context, {
    required String name,
    required String email,
    required String password,
  }) async {
    emit(AuthLoading());
    signupLoading = true;
    try {
      final userCred = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      final SellerEntitiy user = SellerEntitiy(
        id: null,
        image: null,
        bgImage: null,
        name: name,
        firebaseId: userCred.user?.uid ?? '',
        email: userCred.user?.email ?? '',
        address: null,
        whatsappNumber: null,
        phoneNumber: null,
        governorate: null,
        createAt: null,
        isVerified: null,
        soldItems: null,
        nationalIdImage: null,
        reviews: null,
        products: null,
      );

      // await CacheHelper.cacheUserModel(user);
      signupLoading = false;
      emit(AuthSuccess());
      await context.read<UserCubit>().createSeller(user);
      pushAndRemoveUntil(context, AppRoutes.main);
      ResponseHelper.onSuccess(message: 'Signup Success, welcome $name');
    } on FirebaseException catch (e) {
      if (e.code == 'weak-password') {
        signupLoading = false;
        emit(AuthFailer());
        ResponseHelper.onFailure(message: 'Password is too weak');
      } else if (e.code == 'email-already-in-use') {
        signupLoading = false;
        emit(AuthFailer());
        ResponseHelper.onFailure(message: 'The account already exists');
      } else {
        signupLoading = false;
        emit(AuthFailer());
        ResponseHelper.onFailure(message: _getErrorMessage(e.code));
      }
    } catch (e) {
      signupLoading = false;
      emit(AuthFailer());
      ResponseHelper.onFailure(message: e.toString());
    }
  }

  //* login
  Future<void> Login(
    BuildContext context, {
    required String email,
    required String password,
  }) async {
    emit(AuthLoading());
    loginLoading = true;
    try {
      final userCred = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      final SellerEntitiy user = SellerEntitiy(
        id: null,
        image: null,
        bgImage: null,
        firebaseId: userCred.user?.uid ?? '',
        email: userCred.user?.email ?? '',
        name: userCred.user?.displayName ?? '',
        address: null,
        whatsappNumber: null,
        phoneNumber: null,
        governorate: null,
        createAt: null,
        isVerified: null,
        soldItems: null,
        nationalIdImage: null,
      );
      // await CacheHelper.cacheUserModel(user); //! dont cache
      loginLoading = false;
      context.read<UserCubit>().currentuser = user;
      await context.read<UserCubit>().getAllSellers(
        shouldGetCurrentSeller: true,
      );
      pushAndRemoveUntil(context, AppRoutes.main);
      emit(AuthSuccess());
      ResponseHelper.onSuccess(
        message:
            'Login Success , welcome back ${context.read<UserCubit>().currentuser?.name}',
      );
    } on FirebaseException catch (e) {
      loginLoading = false;
      emit(AuthFailer());
      ResponseHelper.onFailure(message: _getErrorMessage(e.code));
    } catch (e) {
      loginLoading = false;
      emit(AuthFailer());
      ResponseHelper.onFailure(message: e.toString());
    }
  }

  //* error messages
  String _getErrorMessage(String errorCode) {
    switch (errorCode) {
      case 'user-not-found':
        return 'No user found for that email';
      case 'wrong-password':
        return 'Wrong password provided';
      case 'invalid-email':
        return 'Email address is invalid';
      case 'network-request-failed':
        return 'Check your internet connection';
      case 'weak-password':
        return 'Password is too weak';
      case 'email-already-in-use':
        return 'The account already exists';
      default:
        return 'Authentication failed: $errorCode';
    }
  }

  //* logout
  Future<void> logout(BuildContext context) async {
    await FirebaseAuth.instance.signOut();
    await CacheHelper.removeUserModel();
    context.read<SavedCubit>().clearSavedProducts();
    pushAndRemoveUntil(context, AppRoutes.login);
    emit(AuthInitial());
  }
}
