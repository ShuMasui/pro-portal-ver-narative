import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:pro_portal_mobile/core/auth/domain/auth_repo.dart';

part 'viewmodels.g.dart';

@riverpod
class Viewmodels extends _$Viewmodels {
  @override
  Future<void> build() async {}

  Future<void> signOut() async {
    await ref.read(authProvider).signOut();
  }
}
