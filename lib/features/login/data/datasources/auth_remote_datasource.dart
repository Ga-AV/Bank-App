import 'package:bank_app/features/login/data/models/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract class AuthRemoteDatasource {
  Future<UserModel> login({required String email, required String password});

  Future<void> logout();
}

class AuthRemoteDatasourceImpl implements AuthRemoteDatasource {
  final FirebaseAuth firebaseAuth;

  AuthRemoteDatasourceImpl(this.firebaseAuth);

  @override
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    final credential = await firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = credential.user;

    if (user == null) {
      throw Exception('No se pudo obtener el usuario.');
    }

    return UserModel(
      id: user.uid,
      username: user.email ?? email,
      email: user.email ?? email,
      firstName: user.displayName ?? '',
      lastName: '',
      image: user.photoURL ?? '',
      token: await user.getIdToken() ?? '',
    );
  }

  @override
  Future<void> logout() async {
    await firebaseAuth.signOut();
  }
}
