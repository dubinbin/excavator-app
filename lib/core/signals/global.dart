// lib/core/globals/signals.dart
import 'package:signals_flutter/signals_flutter.dart';

// 当前登录用户（null = 未登录）
final currentUser = signal<String?>(null);

// App 语言（跟随系统或手动选择）
final appLocale = signal<String>('system');

// 只读的 computed 示例：是否已登录
final isAuthenticated = computed(() => currentUser.value != null);

// 可选：初始化时从本地加载（Hive / SharedPreferences）
void initGlobalSignals() {
  // 示例：从本地读取主题
  // final savedTheme = prefs.getString('theme');
  // if (savedTheme != null) themeMode.value = ThemeMode.values.byName(savedTheme);
}
