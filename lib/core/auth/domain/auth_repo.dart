import 'package:flutter_riverpod/flutter_riverpod.dart';

/// 認証に関するインターフェース
///
/// 対応していなプロバイダーへの認証では、UnimplementedErrorがが投げられます。
abstract class AuthRepo<T> {
  /// アカウントへのサインイン処理を記述する
  ///
  /// Basic認証のみ
  Future<void> signIn(String email, String password);

  /// 現在のサインインプロバイダーからサインアウトする
  Future<void> signOut();

  /// 何かしらのサインインプロバイダーでサインインしているかどうかを判定する
  Future<bool> isSignedIn();

  /// 認証状態の変化を監視するストリームを提供する
  Stream<T?> authStateChanges();

  /// Google SSOでサインインする
  Future<void> signInWithGoogle();

  /// Apple SSOでサインインする
  Future<void> signInWithApple();

  /// X SSOでサインインする
  Future<void> signInWithX();
}

/// 認証プロバイダーのProvider
///
/// DI前はUnimplementedErrorが投げられます。
final authProvider = Provider<AuthRepo>((ref) => throw UnimplementedError());

/// 認証プロバイダーの中の，認証状態関しストリーム用のProvider
///
/// ref.watch(authStreamProvider) -> Stream<T?>
final authStreamProvider = StreamProvider(
  (ref) => ref.watch(authProvider).authStateChanges(),
);
