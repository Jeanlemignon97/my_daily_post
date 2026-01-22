import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:task/features/user/data/repositories/user_repository_impl.dart';
import 'package:task/features/user/domain/repository/user_repository.dart';

final userReposityProvider =
    Provider<UserRepository>((ref) => UserRepositoryImpl());

