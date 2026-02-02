import 'package:flutter/material.dart';
// 或 import 'package:signals/signals.dart';

import 'router.dart'; // 导入路由配置
// 示例首页

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Excavator App',
      debugShowCheckedModeBanner: false,

      // 主题（可后续抽到 core/theme/）
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      darkTheme: ThemeData.dark(useMaterial3: true),
      themeMode: ThemeMode.system, // 或用 signal 控制
      // 核心：接入 GoRouter
      routerConfig: router, // 来自 router.dart 的全局 GoRouter 实例
      // 可选：如果你有全局的 Signals 需要在最外层初始化（极少需要）
      // builder: (context, child) {
      //   return Watch.builder(builder: (_) => child!);
      // },
    );
  }
}
