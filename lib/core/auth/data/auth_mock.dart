import 'dart:async';

import '../domain/auth_repo.dart';

class AuthMock extends AuthRepo<bool> {
  final StreamController<bool?> _authStreamMockController =
      StreamController<bool?>();
  bool isSingninMock = false;

  @override
  Stream<bool?> authStateChanges() {
    return _authStreamMockController.stream;
  }

  @override
  Future<bool> isSignedIn() {
    throw Future.value(isSingninMock);
  }

  @override
  Future<void> signIn(String email, String password) async {
    isSingninMock = true;
    _authStreamMockController.sink.add(true);
    return Future.value();
  }

  @override
  Future<void> signInWithApple() {
    // TODO: implement signInWithApple
    throw UnimplementedError();
  }

  @override
  Future<void> signInWithGoogle() {
    isSingninMock = true;
    _authStreamMockController.sink.add(true);
    return Future.value();
  }

  @override
  Future<void> signInWithX() {
    // TODO: implement signInWithX
    throw UnimplementedError();
  }

  @override
  Future<void> signOut() {
    isSingninMock = false;
    _authStreamMockController.sink.add(null);
    return Future.value();
  }
}
