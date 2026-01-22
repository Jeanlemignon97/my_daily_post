import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:task/features/user/domain/entities/user.dart';
import 'package:task/features/user/presentation/providers/usecases_providers.dart';

final usersListProvider = StreamProvider<List<UserEntity>>(
    (ref) => ref.watch(getListUserUsecaseProvider).execute());
