import 'package:flutter/material.dart';

class HomeMiddleControlPanel extends StatefulWidget {
  const HomeMiddleControlPanel({super.key});

  @override
  State<HomeMiddleControlPanel> createState() => _HomeMiddleControlPanelState();
}

class _HomeMiddleControlPanelState extends State<HomeMiddleControlPanel> {
  double volume = 0.5;
  String selectedMode = 'TRAINING';

  IconData getModeIcon(String? mode) {
    if (mode == 'TRAINING') {
      return Icons.train;
    } else if (mode == 'SIMULATION') {
      return Icons.monitor;
    } else if (mode == 'CHALLENGE') {
      return Icons.build;
    }
    return Icons.build;
  }

  Widget _buildModeButton(String mode) {
    final bool isSelected = selectedMode == mode;
    return Expanded(
      child: ElevatedButton(
        onPressed: () {
          setState(() {
            selectedMode = mode;
          });
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: isSelected
              ? const Color.fromARGB(222, 255, 230, 0)
              : Colors.grey[800],
          foregroundColor: isSelected ? Colors.black : Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              getModeIcon(mode),
              color: isSelected ? Colors.black : Colors.white,
              size: 14,
            ),
            const SizedBox(width: 8),
            Text(
              mode,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: isSelected ? Colors.black : Colors.white,
              ),
            ),
            const SizedBox(width: 5),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(10.0),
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
      child: Stack(
        children: [
          // 3D View Placeholder
          Center(
            child: Container(
              width: double.infinity,
              height: double.infinity,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 20, 20, 20),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // 3D Excavator Placeholder
                  Container(
                    width: 300,
                    height: 300,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 40, 40, 40),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: const Color(0xFFFFEB3B).withOpacity(0.3),
                        width: 2,
                      ),
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.construction,
                        size: 120,
                        color: Color(0xFFFFEB3B),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Rotatable 3D View Indicator
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.rotate_right,
                        color: Color(0xFFFFEB3B),
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'ROTATABLE 3D VIEW',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 16,
            child: Center(
              child: SizedBox(
                width: MediaQuery.of(context).size.width * 0.4,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildModeButton('TRAINING'),
                    const SizedBox(width: 8),
                    _buildModeButton('SIMULATION'),
                    const SizedBox(width: 8),
                    _buildModeButton('CHALLENGE'),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
