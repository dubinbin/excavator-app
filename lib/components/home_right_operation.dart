import 'package:flutter/material.dart';

class HomeRightOperation extends StatefulWidget {
  const HomeRightOperation({super.key});

  @override
  State<HomeRightOperation> createState() => _HomeRightOperationState();
}

class _HomeRightOperationState extends State<HomeRightOperation> {
  double liftPositionX = 10.2;
  double rotateAngle = 35.0;
  double digPositionY = 5.1;

  Widget _buildInfoCard({
    required IconData icon,
    required String label,
    required String value,
    required String unit,
    Color? iconColor,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 5.0),
      padding: const EdgeInsets.only(
        bottom: 5.0,
        left: 5.0,
        right: 5.0,
        top: 5.0,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color.fromARGB(255, 42, 42, 42).withOpacity(0.8),
            const Color.fromARGB(255, 32, 32, 32).withOpacity(0.8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: (iconColor ?? const Color(0xFFFFEB3B)).withOpacity(0.3),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
          BoxShadow(
            color: (iconColor ?? const Color(0xFFFFEB3B)).withOpacity(0.1),
            blurRadius: 12,
            offset: const Offset(0, 0),
          ),
        ],
      ),
      child: Row(
        children: [
          // 图标容器
          Container(
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: (iconColor ?? const Color(0xFFFFEB3B)).withOpacity(0.2),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: (iconColor ?? const Color(0xFFFFEB3B)).withOpacity(0.4),
                width: 1,
              ),
            ),
            child: Icon(
              icon,
              color: iconColor ?? const Color(0xFFFFEB3B),
              size: 20,
            ),
          ),
          const SizedBox(width: 14),
          // 标签和数值
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.5,
                  ),
                ),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      value,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      unit,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.6),
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLiftControl() {
    return Container(
      margin: const EdgeInsets.only(bottom: 3.0),
      padding: const EdgeInsets.only(bottom: 3.0, left: 5.0, right: 5.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 标题
          Padding(
            padding: const EdgeInsets.only(bottom: 12.0, left: 4.0),
            child: Row(
              children: [
                Container(
                  width: 4,
                  height: 16,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFEB3B),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 8),
                const Text(
                  'REAL-TIME STATUS',
                  style: TextStyle(
                    color: Color(0xFFFFEB3B),
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
              ],
            ),
          ),
          // DIG 信息卡片
          _buildInfoCard(
            icon: Icons.construction,
            label: 'DIG ANGLE',
            value: rotateAngle.toStringAsFixed(1),
            unit: '°',
            iconColor: const Color(0xFFFFEB3B),
          ),

          _buildInfoCard(
            icon: Icons.arrow_upward,
            label: 'LIFT POSITION',
            value: liftPositionX.toStringAsFixed(1),
            unit: '°',
            iconColor: const Color(0xFFFFEB3B),
          ),

          _buildInfoCard(
            icon: Icons.fork_right,
            label: 'ROTATE POSITION',
            value: rotateAngle.toStringAsFixed(1),
            unit: '°',
            iconColor: const Color(0xFFFFEB3B),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: 5.0,
        left: 10.0,
        right: 10.0,
        top: 5.0,
      ),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: const Color.fromARGB(0, 42, 42, 42),
        boxShadow: [
          BoxShadow(
            color: const Color.fromARGB(255, 0, 0, 0),
            blurRadius: 15.0,
            offset: const Offset(5, 10),
          ),
        ],
        borderRadius: BorderRadius.circular(15.0),
        image: const DecorationImage(
          image: AssetImage('assets/bg.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: _buildLiftControl(),
    );
  }
}
