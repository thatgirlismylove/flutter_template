import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../routes/app_router.dart';
import 'auth_providers.dart';

final goRouterProvider = Provider<GoRouter>((ref) {
  final auth = ref.watch(authNotifierProvider);

  // 👇 关键：让 GoRouter 知道 auth 变了
  ref.listen(authNotifierProvider, (_, _) {});

  // 需要登录的页面
  const Set<String> protectedRoutes = {
    '/my'
  };

  return GoRouter(
    routes: routes,
    redirect: (context, state) {
      final isLoggedIn = auth.token != null;
      final location = state.matchedLocation;

      // 未登录访问受保护页面
      if (!isLoggedIn && protectedRoutes.contains(location)) {
        return '/login';
      }

      return null;
    },
  );
});
