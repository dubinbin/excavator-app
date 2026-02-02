import 'package:flutter/material.dart';

class HeaderMessageBox extends StatefulWidget {
  const HeaderMessageBox({super.key});

  @override
  State<HeaderMessageBox> createState() => _HeaderMessageBoxState();
}

class _HeaderMessageBoxState extends State<HeaderMessageBox> {
  int unreadCount = 3; // 未读消息数量
  String currentMessage = 'System Ready'; // 当前消息

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // 点击后可以显示消息列表或详情
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('You have $unreadCount unread messages'),
            duration: const Duration(seconds: 2),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              const Color.fromARGB(255, 42, 42, 42),
              const Color.fromARGB(255, 52, 52, 52),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(25.0),
          border: Border.all(
            color: const Color(0xFFFFEB3B).withOpacity(0.3),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
            BoxShadow(
              color: const Color(0xFFFFEB3B).withOpacity(0.1),
              blurRadius: 12,
              offset: const Offset(0, 0),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 消息图标
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFEB3B).withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.notifications_active,
                    color: Color(0xFFFFEB3B),
                    size: 18,
                  ),
                ),
                // 未读消息数量徽章
                if (unreadCount > 0)
                  Positioned(
                    right: -4,
                    top: -4,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 16,
                        minHeight: 16,
                      ),
                      child: Text(
                        unreadCount > 9 ? '9+' : '$unreadCount',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 12),
            // 消息内容
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  currentMessage,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (unreadCount > 0)
                  Text(
                    '$unreadCount new message${unreadCount > 1 ? 's' : ''}',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.6),
                      fontSize: 11,
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 8),
            // 箭头图标
            Icon(
              Icons.arrow_forward_ios,
              color: Colors.white.withOpacity(0.5),
              size: 12,
            ),
          ],
        ),
      ),
    );
  }
}
