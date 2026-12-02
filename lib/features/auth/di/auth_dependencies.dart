import 'package:eatik_app/core/di/firebase_dependencies.dart';
import 'package:eatik_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:eatik_app/features/auth/data/datasources/auth_remote_data_source_impl.dart';
import 'package:eatik_app/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:eatik_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:eatik_app/features/auth/domain/usecases/login.dart';
import 'package:eatik_app/features/auth/domain/usecases/logout.dart';
import 'package:eatik_app/features/auth/domain/usecases/observe_session.dart';
import 'package:eatik_app/features/auth/domain/usecases/refresh_session.dart';
import 'package:eatik_app/features/auth/domain/usecases/register.dart';
import 'package:eatik_app/features/auth/domain/usecases/reset_password.dart';
import 'package:eatik_app/features/auth/domain/usecases/send_email_verification.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final authRemoteDataSourceProvider = Provider<AuthRemoteDataSource>((ref) {
  return AuthRemoteDataSourceImpl(ref.watch(firebaseAuthProvider));
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl(ref.watch(authRemoteDataSourceProvider));
});

final loginProvider = Provider<Login>((ref) {
  return Login(ref.watch(authRepositoryProvider));
});

final registerProvider = Provider<Register>((ref) {
  return Register(ref.watch(authRepositoryProvider));
});

final logoutProvider = Provider<Logout>((ref) {
  return Logout(ref.watch(authRepositoryProvider));
});

final resetPasswordProvider = Provider<ResetPassword>((ref) {
  return ResetPassword(ref.watch(authRepositoryProvider));
});

final sendEmailVerificationProvider = Provider<SendEmailVerification>((ref) {
  return SendEmailVerification(ref.watch(authRepositoryProvider));
});

final refreshSessionProvider = Provider<RefreshSession>((ref) {
  return RefreshSession(ref.watch(authRepositoryProvider));
});

final observeSessionProvider = Provider<ObserveSession>((ref) {
  return ObserveSession(ref.watch(authRepositoryProvider));
});
