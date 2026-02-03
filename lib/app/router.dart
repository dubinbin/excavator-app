import 'package:excavator_app/features/setting/setting_page.dart';
import 'package:go_router/go_router.dart';
import 'package:excavator_app/features/home/home_page.dart';
import 'package:flutter/material.dart';

final GoRouter router = GoRouter(
  initialLocation: '/', // 启动默认路径
  // 可选：错误页面（404）
  errorBuilder: (context, state) => Scaffold(
    appBar: AppBar(title: const Text('页面不存在')),
    body: Center(child: Text('404 - ${state.uri.toString()}')),
  ),

  routes: <RouteBase>[
    GoRoute(
      path: '/',
      name: 'home', // 可选：命名路由，方便 context.goNamed('home')
      builder: (context, state) => const HomePage(),
    ),
    GoRoute(
      path: '/setting',
      name: 'setting',
      builder: (context, state) => const SettingPage(),
    ),
    // 后续加路由示例：
    // GoRoute(
    //   path: '/profile',
    //   builder: (context, state) => const ProfilePage(),
    // ),
    // GoRoute(
    //   path: '/settings',
    //   builder: (context, state) => const SettingsPage(),
    // ),
  ],

  // 可选：全局重定向（比如未登录跳登录页）
  // redirect: (context, state) {
  //   final isLoggedIn = useIsLoggedIn().value; // 假设你有全局登录信号
  //   if (!isLoggedIn && state.uri.toString() != '/login') {
  //     return '/login';
  //   }
  //   return null;
  // },
);
