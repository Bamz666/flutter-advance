import 'package:equatable/equatable.dart';

class AuthSession extends Equatable {
  const AuthSession({
    required this.uid,
    required this.email,
    required this.nama,
    required this.emailTerverifikasi,
  });

  final String uid;
  final String email;
  final String nama;
  final bool emailTerverifikasi;

  @override
  List<Object?> get props => [uid, email, nama, emailTerverifikasi];
}
