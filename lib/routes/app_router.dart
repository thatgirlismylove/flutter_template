import 'package:go_router/go_router.dart';
import '../pages/my/MyPage.dart';
import '../pages/home/home_page.dart';
import '../pages/login/login_page.dart';

final routes = [
  GoRoute(path: '/', builder: (context, state) => HomePage()),
  GoRoute(path: '/login', builder: (context, state) => LoginPage()),
  GoRoute(path: '/my', builder: (context, state) => Mypage()),
];
