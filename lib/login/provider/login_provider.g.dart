// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$loginEmailControllerHash() =>
    r'19a5a54db450101f4452e2bae97f1be5f9af7d98';

/// See also [loginEmailController].
@ProviderFor(loginEmailController)
final loginEmailControllerProvider =
    AutoDisposeProvider<TextEditingController>.internal(
  loginEmailController,
  name: r'loginEmailControllerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$loginEmailControllerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef LoginEmailControllerRef = AutoDisposeProviderRef<TextEditingController>;
String _$loginPasswordNotifierHash() =>
    r'fa373d0d28ebeb45aab0be8da03228cbbd6b950f';

/// See also [loginPasswordNotifier].
@ProviderFor(loginPasswordNotifier)
final loginPasswordNotifierProvider =
    AutoDisposeProvider<TextEditingController>.internal(
  loginPasswordNotifier,
  name: r'loginPasswordNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$loginPasswordNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef LoginPasswordNotifierRef
    = AutoDisposeProviderRef<TextEditingController>;
String _$loginFormKeyHash() => r'f075db0a639c9c3a39796eafe124a9c2448da3d6';

/// See also [loginFormKey].
@ProviderFor(loginFormKey)
final loginFormKeyProvider = AutoDisposeProvider<GlobalKey<FormState>>.internal(
  loginFormKey,
  name: r'loginFormKeyProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$loginFormKeyHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef LoginFormKeyRef = AutoDisposeProviderRef<GlobalKey<FormState>>;
String _$loginPasswordVisibleHash() =>
    r'397fd9e6a0457c4cc80dd6c2c3ad843794aa02f0';

/// See also [LoginPasswordVisible].
@ProviderFor(LoginPasswordVisible)
final loginPasswordVisibleProvider =
    AutoDisposeNotifierProvider<LoginPasswordVisible, bool>.internal(
  LoginPasswordVisible.new,
  name: r'loginPasswordVisibleProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$loginPasswordVisibleHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$LoginPasswordVisible = AutoDisposeNotifier<bool>;
String _$loginHash() => r'a7fa527fea8e637fa1f6ad0efc0ab281ce2f8af1';

/// See also [Login].
@ProviderFor(Login)
final loginProvider = AutoDisposeNotifierProvider<Login, LoginState>.internal(
  Login.new,
  name: r'loginProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$loginHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$Login = AutoDisposeNotifier<LoginState>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
