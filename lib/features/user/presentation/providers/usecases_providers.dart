import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:task/features/user/domain/usecases/add_user_usecase.dart';
import 'package:task/features/user/domain/usecases/delete_user_usecase.dart';
import 'package:task/features/user/domain/usecases/get_list_user_usecase.dart';
import 'package:task/features/user/domain/usecases/update_user_usecase.dart';
import 'package:task/features/user/presentation/providers/repository_provider.dart';

final addUserUseCaseProvider = Provider<AddUserUsecase>(
  (ref) => AddUserUsecase(ref.watch(userReposityProvider)),
);

final updateUserUsecaseProvider = Provider((ref) {
  final repository = ref.watch(userReposityProvider);
  return UpdateUserUsecase(repository);
});

final getListUserUsecaseProvider = Provider<GetListUserUsecase>(
    (ref) => GetListUserUsecase(ref.watch(userReposityProvider)));

final deleteUserUsecaseProvider = Provider<DeleteUserUsecase>(
    (ref) => DeleteUserUsecase(ref.watch(userReposityProvider)));