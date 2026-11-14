import 'package:WinWin/Modules/categories/data/remote/remote_product_repo.dart';
import 'package:WinWin/Modules/categories/data/repos/product_repo_impl.dart';
import 'package:WinWin/Modules/categories/domain/repos/product_repo.dart';
import 'package:WinWin/Modules/categories/presentation/cubit/product/products_cubit.dart';
import 'package:WinWin/Modules/main/data/repo/createproduct_repo_impl.dart';
import 'package:WinWin/Modules/main/data/resource/createproduct_remote.dart';
import 'package:WinWin/Modules/main/domain/repo/createProduct_repo.dart';
import 'package:WinWin/Modules/main/presentation/cubit/createProduct/create_product_cubit.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import '../../services/api/domain/services/api_service.dart';
import '../../services/api/domain/services/api_services_imp.dart';

final GetIt locator = GetIt.instance;

void setupLocator() {
  locator.registerLazySingleton<Dio>(() {
    final dio = Dio();

    dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        error: true,
        requestHeader: true,
      ),
    );

    return dio;
  });
  //   locator.registerLazySingleton<ApiServices>(() => ApiServicesImp(locator()));
  //   locator.registerLazySingleton<AuthRepository>(() => AuthRepository(AuthRemoteDataSource(locator())));
  // locator.registerLazySingleton(() => KashierRemoteDataSource(locator()));
  // locator.registerLazySingleton(() => KashierRepository(locator()));
  // locator.registerLazySingleton(() => ModifiersRemoteDataSource(locator()));
  // locator.registerLazySingleton<ModifiersRepository>(() => ModifiersRepositoryImpl(locator()));
  //   locator.registerFactory(() => SortProductCubit(locator()));
  //   locator.registerFactory(() => AddCustomerCubit(locator()));
  //   locator.registerFactory<ModifiersCubit>(() => ModifiersCubit(locator()));
  //   _setupCubitLocator();
  locator.registerLazySingleton<ApiServices>(() => ApiServicesImp(locator()));

  //* repos
  locator.registerLazySingleton<ProductRepo>(
    () => ProductRepoImpl(RemoteProductRepo(api: locator())),
  );

  // auth
  // locator.registerLazySingleton<AuthRepository>(
  //   () => AuthRepository(AuthRemoteDataSource(locator())),
  // );

  //* create product
  // تسجيل الـ Repo
  locator.registerLazySingleton<CreateProductRepo>(
    () => CreateproductRepoImpl(CreateproductRemote(locator())),
  );
  // locator.registerLazySingleton<CreateproductRepoImpl>(
  //   () => CreateproductRepoImpl(locator()),
  // );

  //* cubits
  locator.registerFactory(() => ProductsCubit(locator()));
  locator.registerFactory(() => CreateProductCubit(locator()));
  // locator.registerFactory(() => SortProductCubit(locator()));
  // locator.registerFactory(() => AddCustomerCubit(locator()));

  // _setupCubitLocator();
}

// void _setupCubitLocator() {
//   locator.registerFactory<SplashCubit>(() => SplashCubit());
//   // locator.registerFactory<UserCubit>(() => UserCubit(locator<AuthRepository>()));
//   locator.registerFactory<AuthCubit>(
//     () => AuthCubit(locator<AuthRepository>()),
//   );
// }
