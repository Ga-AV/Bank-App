import 'package:bank_app/core/notifications/presentation/providers/notification_provider.dart';
import 'package:bank_app/features/login/data/datasources/auth_remote_datasource.dart';
import 'package:bank_app/features/login/domain/repositories/auth_repository.dart';
import 'package:bank_app/features/login/data/repositories/auth_repository_impl.dart';
import 'package:bank_app/features/login/domain/usecases/login_usecase.dart';
import 'package:bank_app/features/login/presentation/state/login_state.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final firebaseAuthProvider = Provider<FirebaseAuth>((ref) {
  return FirebaseAuth.instance;
});

final authRemoteDatasourceProvider = Provider<AuthRemoteDatasource>((ref) {
  final firebaseAuth = ref.watch(firebaseAuthProvider);

  return AuthRemoteDatasourceImpl(firebaseAuth);
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final datasource = ref.watch(authRemoteDatasourceProvider);

  return AuthRepositoryImpl(datasource);
});

final loginUseCaseProvider = Provider<LoginUseCase>((ref) {
  final repository = ref.watch(authRepositoryProvider);

  return LoginUseCase(repository);
});

final authProvider = NotifierProvider<AuthNotifier, LoginState>(
  AuthNotifier.new,
);

class AuthNotifier extends Notifier<LoginState> {
  @override
  LoginState build() {
    return const LoginInitialState();
  }

  Future<void> login({required String email, required String password}) async {
    try {
      state = const LoginLoadingState();

      final useCase = ref.read(loginUseCaseProvider);

      final user = await useCase(email: email, password: password);

      state = LoginSuccessState(
        user.firstName.isNotEmpty ? user.firstName : user.email,
      );
    } on FirebaseAuthException catch (e) {
      state = LoginErrorState(_getFirebaseAuthErrorMessage(e));
    } catch (e) {
      state = LoginErrorState(e.toString());
    }
  }

  Future<void> checkSession() async {
    state = const LoginCheckingCacheState();

    final firebaseAuth = ref.read(firebaseAuthProvider);

    final user = firebaseAuth.currentUser;

    if (user != null) {
      state = LoginSuccessState(user.displayName ?? user.email ?? 'Usuario');
    } else {
      state = const LoginInitialState();
    }
  }

  Future<void> logout() async {
    final notificationRepository = ref.read(notificationRepositoryProvider);
    await notificationRepository.removeToken();
    final firebaseAuth = ref.read(firebaseAuthProvider);
    await firebaseAuth.signOut();
    state = const LoginInitialState();
  }

  String _getFirebaseAuthErrorMessage(FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-email':
        return 'El correo electrónico no es válido.';

      case 'user-not-found':
        return 'No existe una cuenta con este correo.';

      case 'wrong-password':
        return 'La contraseña es incorrecta.';

      case 'invalid-credential':
        return 'El correo o la contraseña son incorrectos.';

      case 'user-disabled':
        return 'Esta cuenta ha sido deshabilitada.';

      case 'too-many-requests':
        return 'Demasiados intentos. Intenta nuevamente más tarde.';

      case 'network-request-failed':
        return 'No hay conexión a internet.';

      default:
        return 'No se pudo iniciar sesión.';
    }
  }
}
