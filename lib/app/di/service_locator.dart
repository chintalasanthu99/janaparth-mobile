import 'package:academy/features/profile/data/datasources/profile_remote_data_source.dart';
import 'package:academy/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:academy/features/profile/domain/repositories/profile_repository.dart';
import 'package:academy/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:get_it/get_it.dart';

import '../../core/api/api_interceptor.dart';
import '../../core/network/dio_client.dart';
import '../../core/storage/secure_storage_service.dart';

import '../../features/auth/data/datasources/auth_remote_data_source.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';

import '../../features/auth/domain/repositories/auth_repository.dart';

import '../../features/auth/presentation/bloc/auth_bloc.dart';

import '../../features/home/data/datasources/home_remote_data_source.dart';

import '../../features/home/data/repositories/home_repository_impl.dart';

import '../../features/home/domain/repositories/home_repository.dart';

import '../../features/home/presentation/bloc/home_bloc.dart';

import '../../features/search/data/datasources/search_remote_data_source.dart';

import '../../features/search/data/repositories/search_repository_impl.dart';

import '../../features/search/domain/repositories/search_repository.dart';

import '../../features/search/presentation/bloc/search_bloc.dart';

import '../../features/course_details/data/datasources/course_details_remote_data_source.dart';

import '../../features/course_details/data/repositories/course_details_repository_impl.dart';

import '../../features/course_details/domain/repositories/course_details_repository.dart';

import '../../features/course_details/presentation/bloc/course_details_bloc.dart';

import '../../features/media/data/datasources/media_remote_data_source.dart';

import '../../features/purchase/data/datasources/purchase_remote_data_source.dart';

import '../../features/purchase/data/repositories/purchase_repository_impl.dart';

import '../../features/purchase/domain/repositories/purchase_repository.dart';

import '../../features/purchase/presentation/bloc/purchase_bloc.dart';

import '../../features/my_courses/data/datasources/my_courses_remote_data_source.dart';

import '../../features/my_courses/data/repositories/my_courses_repository_impl.dart';

import '../../features/my_courses/domain/repositories/my_courses_repository.dart';

import '../../features/my_courses/presentation/bloc/my_courses_bloc.dart';

final GetIt sl = GetIt.instance;

Future<void> initializeDependencies() async {

  // STORAGE

  sl.registerLazySingleton<SecureStorageService>(
    SecureStorageService.new,
  );

  // API INTERCEPTOR

  sl.registerLazySingleton<ApiInterceptor>(
        () => ApiInterceptor(
      sl<SecureStorageService>(),
    ),
  );

  // NETWORK

  sl.registerLazySingleton<DioClient>(
        () => DioClient(
      sl<ApiInterceptor>(),
    ),
  );

  // DATA SOURCES

  sl.registerLazySingleton<AuthRemoteDataSource>(
        () => AuthRemoteDataSource(
      sl<DioClient>(),
    ),
  );

  sl.registerLazySingleton<
      HomeRemoteDataSource>(
        () => HomeRemoteDataSource(
      sl<DioClient>(),
    ),
  );

  sl.registerLazySingleton<
      SearchRemoteDataSource>(
        () => SearchRemoteDataSource(
      sl<DioClient>(),
    ),
  );

  // REPOSITORIES

  sl.registerLazySingleton<AuthRepository>(
        () => AuthRepositoryImpl(
      sl<AuthRemoteDataSource>(),
      sl<SecureStorageService>(),
    ),
  );

  sl.registerLazySingleton<
      HomeRepository>(
        () => HomeRepositoryImpl(
      sl<HomeRemoteDataSource>(),
    ),
  );

  sl.registerLazySingleton<
      SearchRepository>(
        () => SearchRepositoryImpl(
      sl<SearchRemoteDataSource>(),
    ),
  );

  sl.registerLazySingleton<
    CourseDetailsRemoteDataSource>(
  () => CourseDetailsRemoteDataSource(
    sl<DioClient>(),
  ),
);

sl.registerLazySingleton<
    CourseDetailsRepository>(
  () => CourseDetailsRepositoryImpl(
    sl<CourseDetailsRemoteDataSource>(),
  ),
);

  // BLOCS

  sl.registerFactory<AuthBloc>(
        () => AuthBloc(
      sl<AuthRepository>(),
    ),
  );

  sl.registerFactory<HomeBloc>(
        () => HomeBloc(
      sl<HomeRepository>(),
    ),
  );

  sl.registerFactory<SearchBloc>(
        () => SearchBloc(
      sl<SearchRepository>(),
    ),
  );
  sl.registerFactory<
    CourseDetailsBloc>(
  () => CourseDetailsBloc(
    sl<CourseDetailsRepository>(),
  ),
);

sl.registerLazySingleton<
    MediaRemoteDataSource>(
  () => MediaRemoteDataSource(
    sl<DioClient>(),
  ),
);

sl.registerLazySingleton<
    PurchaseRemoteDataSource>(
  () => PurchaseRemoteDataSource(
    sl<DioClient>(),
  ),
);

sl.registerLazySingleton<
    PurchaseRepository>(
  () => PurchaseRepositoryImpl(
    sl<PurchaseRemoteDataSource>(),
  ),
);
sl.registerFactory<PurchaseBloc>(
  () => PurchaseBloc(
    sl<PurchaseRepository>(),
  ),
);

sl.registerLazySingleton<
    MyCoursesRemoteDataSource>(
      () => MyCoursesRemoteDataSource(
    sl<DioClient>(),
  ),
);

sl.registerLazySingleton<
    MyCoursesRepository>(
      () => MyCoursesRepositoryImpl(
    sl<MyCoursesRemoteDataSource>(),
  ),
);

sl.registerFactory<MyCoursesBloc>(
      () => MyCoursesBloc(
    sl<MyCoursesRepository>(),
  ),
);

/// PROFILE
sl.registerLazySingleton<
    ProfileRemoteDataSource>(
  () => ProfileRemoteDataSource(
    sl<DioClient>(),
  ),
);

sl.registerLazySingleton<
    ProfileRepository>(
  () => ProfileRepositoryImpl(
    sl<
        ProfileRemoteDataSource>(),
  ),
);

sl.registerFactory<
    ProfileBloc>(
  () => ProfileBloc(
    sl<ProfileRepository>(),
  ),
);

}