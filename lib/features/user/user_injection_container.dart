import 'package:wapp/features/user/data/data_source/remote/user_remote_data_source.dart';
import 'package:wapp/features/user/data/data_source/remote/user_remote_data_source_impl.dart';
import 'package:wapp/features/user/data/repository/user_repository_impl.dart';
import 'package:wapp/features/user/domain/repository/user_repository.dart';
import 'package:wapp/features/user/domain/usecases/credential/get_current_uid_usecase.dart';
import 'package:wapp/features/user/domain/usecases/credential/is_sign_in_usecase.dart';
import 'package:wapp/features/user/domain/usecases/credential/sign_in_with_phone_number_usecase.dart';
import 'package:wapp/features/user/domain/usecases/credential/sign_out_usecase.dart';
import 'package:wapp/features/user/domain/usecases/credential/verify_phone_number_usecsae.dart';
import 'package:wapp/features/user/domain/usecases/user/create_user_usecase.dart';
import 'package:wapp/features/user/domain/usecases/user/get_all_users_usecase.dart';
import 'package:wapp/features/user/domain/usecases/user/get_device_number_usecase.dart';
import 'package:wapp/features/user/domain/usecases/user/get_single_user_usecase.dart';
import 'package:wapp/features/user/domain/usecases/user/update_user_usecase.dart';
import 'package:wapp/features/user/preasentation/cubit/auth/cubit/auth_cubit.dart';
import 'package:wapp/features/user/preasentation/cubit/credential/cubit/credeintial_cubit.dart';
import 'package:wapp/features/user/preasentation/cubit/get_device_number/cubit/get_device_number_cubit.dart';
import 'package:wapp/features/user/preasentation/cubit/get_single_user/cubit/get_single_user_cubit.dart';
import 'package:wapp/features/user/preasentation/cubit/user/cubit/user_cubit.dart';
import 'package:wapp/main_injection_container.dart';

Future<void> userInjectionContainer() async {
  // * CUBITS INJECTION

  sl.registerFactory<AuthCubit>(
    () => AuthCubit(
      getCurrentUidUseCase: sl.call(),
      isSignInUseCase: sl.call(),
      signOutUseCase: sl.call(),
    ),
  );

  sl.registerFactory<UserCubit>(
    () =>
        UserCubit(getAllUsersUseCase: sl.call(), updateUserUseCase: sl.call()),
  );

  sl.registerFactory<GetSingleUserCubit>(
    () => GetSingleUserCubit(getSingleUserUseCase: sl.call()),
  );

  sl.registerFactory<CredeintialCubit>(
    () => CredeintialCubit(
      createUserUseCase: sl.call(),
      signInWithPhoneNumberUseCase: sl.call(),
      verifyPhoneNumberUseCase: sl.call(),
    ),
  );

  sl.registerFactory<GetDeviceNumberCubit>(
    () => GetDeviceNumberCubit(getDeviceNumberUseCase: sl.call()),
  );

  // * USE CASES INJECTION

  sl.registerLazySingleton<GetCurrentUidUseCase>(
    () => GetCurrentUidUseCase(repository: sl.call()),
  );

  sl.registerLazySingleton<IsSignInUseCase>(
    () => IsSignInUseCase(repository: sl.call()),
  );

  sl.registerLazySingleton<SignOutUseCase>(
    () => SignOutUseCase(repository: sl.call()),
  );

  sl.registerLazySingleton<CreateUserUseCase>(
    () => CreateUserUseCase(repository: sl.call()),
  );

  sl.registerLazySingleton<GetAllUsersUseCase>(
    () => GetAllUsersUseCase(repository: sl.call()),
  );

  sl.registerLazySingleton<UpdateUserUseCase>(
    () => UpdateUserUseCase(repository: sl.call()),
  );

  sl.registerLazySingleton<GetSingleUserUseCase>(
    () => GetSingleUserUseCase(repository: sl.call()),
  );

  sl.registerLazySingleton<SignInWithPhoneNumberUseCase>(
    () => SignInWithPhoneNumberUseCase(repository: sl.call()),
  );

  sl.registerLazySingleton<VerifyPhoneNumberUseCase>(
    () => VerifyPhoneNumberUseCase(repository: sl.call()),
  );

  sl.registerLazySingleton<GetDeviceNumberUseCase>(
    () => GetDeviceNumberUseCase(repository: sl.call()),
  );

  // * REPOSITORY & DATA SOURCES INJECTION

  sl.registerLazySingleton<UserRepository>(
    () => UserRepositoryImpl(remoteDataSource: sl.call()),
  );

  sl.registerLazySingleton<UserRemoteDataSource>(
    () => UserRemoteDataSourceImpl(auth: sl.call(), fireStore: sl.call()),
  );
}
