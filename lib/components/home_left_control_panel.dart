import 'package:excavator_app/components/circular_knob_control.dart';
import 'package:excavator_app/components/home_left_slider_control.dart';
import 'package:flutter/material.dart';

class HomeLeftControlPanel extends StatefulWidget {
  const HomeLeftControlPanel({super.key});

  @override
  State<HomeLeftControlPanel> createState() => _HomeLeftControlPanelState();
}

class _HomeLeftControlPanelState extends State<HomeLeftControlPanel> {
  double armAngle = 35.0;

  Widget _buildArmControl() {
    return Container(
      margin: const EdgeInsets.only(bottom: 2.0),
      padding: const EdgeInsets.only(bottom: 2.0, left: 16.0, right: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // BUCKET CONTROL
          CircularKnobControl(
            label: 'ARM CONTROL',
            valueLabel: 'ANGLE',
            value: '${armAngle.toStringAsFixed(1)}°',
            icon: Icons.inventory_2,
            minValue: 0.0,
            maxValue: 5.0,
            currentValue: armAngle,
            onChanged: (value) {
              setState(() {
                armAngle = value;
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSettingButton(IconData icon, String label) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: Colors.grey[800],
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: const Color(0xFFFFEB3B).withOpacity(0.3),
              width: 1,
            ),
          ),
          child: IconButton(
            icon: Icon(icon, color: const Color(0xFFFFEB3B), size: 28),
            onPressed: () {},
          ),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(color: Colors.white, fontSize: 12)),
      ],
    );
  }

  Widget _buildSettings() {
    return Container(
      margin: const EdgeInsets.only(bottom: 10.0),
      padding: const EdgeInsets.only(bottom: 16.0, left: 16.0, right: 16.0),
      child: Container(
        child: Column(
          children: [
            // SETTINGS
            Row(
              children: [
                const Icon(Icons.settings, color: Color(0xFFFFEB3B), size: 20),
                const SizedBox(width: 8),
                const Text(
                  'SETTINGS',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Settings Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildSettingButton(Icons.volume_up, 'AUDIO'),
                _buildSettingButton(Icons.monitor, 'GRAPHICS'),
                _buildSettingButton(Icons.build, 'CONTROLS'),
              ],
            ),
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

      child: Column(
        children: [
          SizedBox(height: 10),
          HomeLeftSliderControl(),
          _buildArmControl(),
          _buildSettings(),
        ],
      ),
    );
  }
}
