import 'dart:async';
import 'dart:io';

import 'package:eatik_app/core/error/failure.dart';
import 'package:eatik_app/core/error/result.dart';
import 'package:firebase_core/firebase_core.dart';

/// Mengubah kode error Firebase menjadi Failure.
Failure mapFirebaseException(FirebaseException error) {
  return switch (error.code) {
    'invalid-credential' ||
    'wrong-password' ||
    'user-not-found' => const ServerFailure('Email atau password salah.'),
    'invalid-email' => const ServerFailure('Format email tidak valid.'),
    'email-already-in-use' => const ServerFailure('Email sudah terdaftar.'),
    'weak-password' => const ServerFailure(
      'Password terlalu lemah (minimal 6 karakter).',
    ),
    'user-disabled' => const ServerFailure('Akun ini dinonaktifkan.'),
    'too-many-requests' => const ServerFailure(
      'Terlalu banyak percobaan. Coba lagi beberapa saat lagi.',
    ),
    'network-request-failed' ||
    'unavailable' ||
    'deadline-exceeded' => const NetworkFailure(),
    'permission-denied' ||
    'unauthenticated' ||
    'requires-recent-login' => const UnauthorizedFailure(),
    'failed-precondition' => const ServerFailure(
      'Query membutuhkan indeks. Lihat tautan pembuatan indeks pada log.',
    ),
    'not-found' => const ServerFailure('Data tidak ditemukan.'),
    _ => const UnknownFailure(),
  };
}

/// Mengubah error apa pun menjadi Failure.
Failure petakanError(Object error) {
  if (error is FirebaseException) return mapFirebaseException(error);
  if (error is SocketException || error is TimeoutException) {
    return const NetworkFailure();
  }
  if (error is FormatException || error is TypeError) {
    return const ParsingFailure();
  }
  return const UnknownFailure();
}

/// Menjalankan aksi Firebase dan mengubah semua kegagalan menjadi Failed.
Future<Result<T>> safeFirebaseCall<T>(Future<T> Function() aksi) async {
  try {
    return Success(await aksi());
  } on Object catch (error) {
    return Failed(petakanError(error));
  }
}

/// Versi untuk Stream: data menjadi Success dan error menjadi Failed.
Stream<Result<T>> safeFirebaseStream<T>(Stream<T> sumber) {
  return sumber.transform(
    StreamTransformer<T, Result<T>>.fromHandlers(
      handleData: (data, sink) => sink.add(Success(data)),
      handleError: (error, stackTrace, sink) {
        sink.add(Failed(petakanError(error)));
      },
    ),
  );
}
