import 'package:WinWin/Modules/auth/data/repo/auth_repo_impl.dart';
import 'package:WinWin/Modules/auth/data/resources/auth_remote_datasource.dart';
import 'package:WinWin/Modules/auth/presentation/cubit/auth_cubit/auth_cubit.dart';
import 'package:WinWin/Modules/auth/presentation/cubit/user_cubit/user_cubit.dart';
import 'package:WinWin/Modules/categories/presentation/cubit/product/products_cubit.dart';
import 'package:WinWin/Modules/chat/presentation/cubit/chat_cubit/chat_cubit.dart';
import 'package:WinWin/Modules/main/presentation/cubit/createProduct/create_product_cubit.dart';
import 'package:WinWin/Modules/main/presentation/cubit/saved/saved_cubit.dart';
import 'package:WinWin/core/services/chat_service.dart';
import 'package:WinWin/core/utils/configuration/locator.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

Future<void> initDataConfiguration() async {}
List<BlocProvider<dynamic>> initProviders() {
  return [
    /// with get_it
    BlocProvider<ProductsCubit>(create: (context) => locator<ProductsCubit>()),
    // BlocProvider<SplashCubit>(create: (context) => locator<SplashCubit>()),
    // BlocProvider<AuthCubit>(create: (context) => locator<AuthCubit>()),
    //   BlocProvider<SortProductCubit>(create: (context) => locator<SortProductCubit>()),
    //   BlocProvider<ModifiersCubit>(create: (context) => locator<ModifiersCubit>()),

    /// with out get_it
    BlocProvider<AuthCubit>(create: (context) => AuthCubit()),
    BlocProvider<ChatCubit>(create: (context) => ChatCubit(ChatService())),
    BlocProvider<SavedCubit>(create: (context) => SavedCubit()),
    BlocProvider<UserCubit>(
      create: (context) => UserCubit(
        AuthRepoImpl(remoteDataSource: AuthRemoteDataSource(locator())),
      ),
    ),
    BlocProvider<CreateProductCubit>(
      create: (context) => CreateProductCubit(locator()),
    ),
  ];
}
