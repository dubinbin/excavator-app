import 'package:flutter/material.dart';

class SettingPage extends StatelessWidget {
  const SettingPage({super.key});

  Widget _buildSettingCell({
    required IconData icon,
    required String title,
    String? subtitle,
    required VoidCallback onTap,
    Color? iconColor,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color.fromARGB(255, 42, 42, 42),
            const Color.fromARGB(255, 32, 32, 32),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: (iconColor ?? const Color(0xFFFFEB3B)).withOpacity(0.2),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12.0),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                // 图标容器
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: (iconColor ?? const Color(0xFFFFEB3B)).withOpacity(
                      0.2,
                    ),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: (iconColor ?? const Color(0xFFFFEB3B)).withOpacity(
                        0.4,
                      ),
                      width: 1,
                    ),
                  ),
                  child: Icon(
                    icon,
                    color: iconColor ?? const Color(0xFFFFEB3B),
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                // 标题和副标题
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (subtitle != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          subtitle,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.6),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                // 箭头图标
                Icon(
                  Icons.chevron_right,
                  color: Colors.white.withOpacity(0.5),
                  size: 24,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 32, 32, 32),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 32, 32, 32),
        elevation: 0,
        title: const Text(
          'Settings',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 16.0),
        children: [
          // 音频设置
          _buildSettingCell(
            icon: Icons.volume_up,
            title: 'Audio Settings',
            subtitle: 'Adjust volume and sound effects',
            iconColor: const Color(0xFFFFEB3B),
            onTap: () {
              // TODO: 实现音频设置功能
            },
          ),
          // 图形设置
          _buildSettingCell(
            icon: Icons.monitor,
            title: 'Graphics Settings',
            subtitle: 'Configure display and quality',
            iconColor: const Color(0xFF4CAF50),
            onTap: () {
              // TODO: 实现图形设置功能
            },
          ),
          // 控制设置
          _buildSettingCell(
            icon: Icons.build,
            title: 'Control Settings',
            subtitle: 'Customize control preferences',
            iconColor: const Color(0xFF2196F3),
            onTap: () {
              // TODO: 实现控制设置功能
            },
          ),
          // 语言设置
          _buildSettingCell(
            icon: Icons.language,
            title: 'Language',
            subtitle: 'Select your preferred language',
            iconColor: const Color(0xFFFF9800),
            onTap: () {
              // TODO: 实现语言设置功能
            },
          ),
          // 关于
          _buildSettingCell(
            icon: Icons.info_outline,
            title: 'About',
            subtitle: 'App version and information',
            iconColor: const Color(0xFF9C27B0),
            onTap: () {
              // TODO: 实现关于功能
            },
          ),
        ],
      ),
    );
  }
}
