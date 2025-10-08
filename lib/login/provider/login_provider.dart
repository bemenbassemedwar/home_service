import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:home_service/login/provider/login_state.dart';
import 'package:home_service/login/repo/auth_repo.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'login_provider.g.dart';

@riverpod
class LoginPasswordVisible extends _$LoginPasswordVisible {
  @override
  bool build() {
    return false;
  }

  void toggle() {
    state = !state;
  }
}

@riverpod
TextEditingController loginEmailController(Ref ref) {
  final controller = TextEditingController();
  ref.onDispose(() {
    controller.dispose();
  });
  return controller;
}

@riverpod
TextEditingController loginPasswordNotifier(Ref ref) {
  final controller = TextEditingController();
  ref.onDispose(() {
    controller.dispose();
  });
  return controller;
}

@riverpod
GlobalKey<FormState> loginFormKey(Ref ref) {
  final key = GlobalKey<FormState>();

  return key;
}

@riverpod
class Login extends _$Login {
  @override
  LoginState build() {
    return LoginInitState();
  }

  Future<void> login() async {
    try {
      final key = ref.read(loginFormKeyProvider);
      if (!key.currentState!.validate()) {
        state = LoginValidateForm();
        return;
      }
      final email = ref.read(loginEmailControllerProvider).text;
      final password = ref.read(loginPasswordNotifierProvider).text;
      state = LoginLoading();
      await AuthRepo.login(email: email, password: password);
      state = LoginSuccess();
    } catch (e) {
      state = LoginError(e.toString());
    }
  }
}
