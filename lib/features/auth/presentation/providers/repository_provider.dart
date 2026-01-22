import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:task/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:task/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:task/features/auth/domain/repository/auth_repository.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) => AuthRepositoryImpl(remoteDataSource: AuthRemoteDataSource()));