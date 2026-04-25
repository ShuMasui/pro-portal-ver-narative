import '../domain/auth_repo.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthImpl extends AuthRepo<User> {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  @override
  Stream<User?> authStateChanges() {
    return _firebaseAuth.authStateChanges();
  }

  @override
  Future<bool> isSignedIn() {
    return Future.value(_firebaseAuth.currentUser != null);
  }

  @override
  Future<void> signIn(String email, String password) {
    return Future.error('Basic認証によるログインは対応していません');
  }

  @override
  Future<void> signInWithApple() {
    // TODO: implement signInWithApple
    throw UnimplementedError('Apple SSOは未実装です');
  }

  @override
  Future<void> signInWithGoogle() {
    return _firebaseAuth
        .signInAnonymously(); // _firebaseAuth.signInWithPopup(GoogleAuthProvider());
  }

  @override
  Future<void> signInWithX() {
    // TODO: implement signInWithX
    throw UnimplementedError('X SSOは未実装です');
  }

  @override
  Future<void> signOut() {
    return _firebaseAuth.signOut();
  }
}
