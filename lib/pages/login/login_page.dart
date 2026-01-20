import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:untitled1/providers/auth_providers.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('登录页面'),
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: Icon(Icons.arrow_back_ios, color: Colors.black),
        ),
      ),
      body: Center(
        child: Consumer(
          builder: (context, ref, _) {
            final isLoggedIn = ref.watch(authNotifierProvider).isLoggedIn;

            return GestureDetector(
              child: Text(isLoggedIn ? '退出' : '登录'),
              onTap: () {
                final authProvider = ref.read(authNotifierProvider.notifier);
                if (!isLoggedIn) {
                  authProvider.updateAuthState(
                    isLoggedIn: true,
                    token: 'this is a token',
                  );
                } else {
                  authProvider.updateAuthState(
                    isLoggedIn: false,
                    token: null,
                  );
                }
                context.pop();
              },
            );
          },
        ),
      ),
    );
  }
}
