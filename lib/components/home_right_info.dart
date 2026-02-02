import 'package:flutter/material.dart';

class HomeRightInfo extends StatefulWidget {
  const HomeRightInfo({super.key});

  @override
  State<HomeRightInfo> createState() => _HomeRightInfoState();
}

class _HomeRightInfoState extends State<HomeRightInfo> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: 5.0,
        left: 10.0,
        right: 10.0,
        top: 10.0,
      ),
      padding: const EdgeInsets.only(
        bottom: 16.0,
        left: 16.0,
        right: 16.0,
        top: 12.0,
      ),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // STATUS INDICATORS
          Row(
            children: [
              const Icon(Icons.build, color: Color(0xFFFFEB3B), size: 20),
              const SizedBox(width: 8),
              const Text(
                'STATUS INDICATORS',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Engine Temp
          _buildStatusIndicator(
            icon: Icons.thermostat,
            label: 'ENGINE TEMP',
            value: 'NORMAL',
            progress: 0.7,
            color: Colors.green,
          ),
          const SizedBox(height: 12),
          // Fuel Level
          _buildStatusIndicator(
            icon: Icons.local_gas_station,
            label: 'FUEL LEVEL',
            value: '80%',
            progress: 0.8,
            color: const Color(0xFFFFEB3B),
          ),
          const SizedBox(height: 12),
          // Connection
          _buildStatusIndicator(
            icon: Icons.wifi,
            label: 'CONNECTION',
            value: 'STABLE',
            progress: 1.0,
            color: Colors.green,
          ),
        ],
      ),
    );
  }

  Widget _buildStatusIndicator({
    required IconData icon,
    required String label,
    required String value,
    required double progress,
    required Color color,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: color, size: 18),
            const SizedBox(width: 8),
            Text(
              '$label: $value',
              style: const TextStyle(color: Colors.white, fontSize: 12),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Container(
          height: 6,
          decoration: BoxDecoration(
            color: Colors.grey[800],
            borderRadius: BorderRadius.circular(3),
          ),
          child: FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: progress,
            child: Container(
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
