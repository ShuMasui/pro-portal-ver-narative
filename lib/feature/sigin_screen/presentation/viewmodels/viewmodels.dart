import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pro_portal_mobile/core/auth/domain/auth_repo.dart';

class ViewModel extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  Future<void> signInWithGoogle() async {
    final auth = ref.watch(authProvider);
    await auth.signInWithGoogle();
  }
}

final viewmodel = AsyncNotifierProvider<ViewModel, void>(() => ViewModel());
