import 'package:flutter/widgets.dart';
import 'package:home_service/core/request/user_model_params.dart';
import 'package:home_service/login/repo/auth_repo.dart';
import 'package:home_service/signup/provider/signup_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'signup_provider.g.dart';

@riverpod
class SignupPasswordVisible extends _$SignupPasswordVisible {
  @override
  bool build() => false;

  void toggle() => state = !state;
}

@riverpod
class SignupCheck extends _$SignupCheck {
  @override
  bool build() => false;

  void toggle() => state = !state;
}

@riverpod
TextEditingController signupNameController(SignupNameControllerRef ref) {
  final controller = TextEditingController();
  ref.onDispose(controller.dispose);
  return controller;
}

@riverpod
TextEditingController signupEmailController(SignupEmailControllerRef ref) {
  final controller = TextEditingController();
  ref.onDispose(controller.dispose);
  return controller;
}

@riverpod
TextEditingController signupPasswordController(
    SignupPasswordControllerRef ref) {
  final controller = TextEditingController();
  ref.onDispose(controller.dispose);
  return controller;
}

@riverpod
GlobalKey<FormState> signupFormKey(SignupFormKeyRef ref) {
  final key = GlobalKey<FormState>();
  return key;
}

@riverpod
AuthRepo authRepo(AuthRepoRef ref) => AuthRepo();

@riverpod
class Signup extends _$Signup {
  @override
  SignupState build() => SignupInitState();

  Future<void> signup() async {
    final key = ref.read(signupFormKeyProvider);
    if (!key.currentState!.validate()) {
      state = SignupValidateForm();
      return;
    }

    final email = ref.read(signupEmailControllerProvider).text;
    final password = ref.read(signupPasswordControllerProvider).text;
    final name = ref.read(signupNameControllerProvider).text;

    state = SignupLoading();
    final repo = ref.read(authRepoProvider);

    try {
      await AuthRepo.register(
        UserModelParams(name: name, email: email, password: password),
      );
      state = SignupSuccess();
    } catch (e) {
      state = SignupError(e.toString());
    }
  }
}
