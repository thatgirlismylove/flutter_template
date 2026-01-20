import 'package:flutter_riverpod/flutter_riverpod.dart';

final authNotifierProvider = NotifierProvider.autoDispose<AuthNotifier, AuthState>(
  AuthNotifier.new,
);

class AuthState {
  final bool isLoggedIn;
  final String? token;

  const AuthState({this.isLoggedIn = false, this.token});

  AuthState copyWith({bool? isLoggedIn, String? token}) {
    return AuthState(
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
      token: token ?? this.token,
    );
  }
}

class AuthNotifier extends Notifier<AuthState> {
  @override
  AuthState build() {
    return const AuthState();
  }

  // 更新权限状态
  void updateAuthState({bool? isLoggedIn, String? token}) {
    state = state.copyWith(isLoggedIn: isLoggedIn, token: token);
  }

  // 退出登录
  void logout() {
    state = const AuthState();
  }
}
