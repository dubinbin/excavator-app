import 'package:excavator_app/components/background_panel.dart';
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
    return BackgroundPanel(
      margin: const EdgeInsets.only(
        bottom: 5.0,
        left: 10.0,
        right: 10.0,
        top: 5.0,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // ARM CONTROL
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
          width: 45,
          height: 45,
          decoration: BoxDecoration(
            color: Colors.grey[800],
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: const Color(0xFFFFEB3B).withOpacity(0.3),
              width: 1,
            ),
          ),
          child: IconButton(
            icon: Icon(icon, color: const Color(0xFFFFEB3B), size: 22),
            onPressed: () {},
          ),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(color: Colors.white, fontSize: 10)),
      ],
    );
  }

  Widget _buildSettings() {
    return BackgroundPanel(
      margin: const EdgeInsets.only(
        bottom: 5.0,
        left: 10.0,
        right: 10.0,
        top: 5.0,
      ),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
        padding: const EdgeInsets.only(bottom: 24),
        child: Column(
          children: [
            // SETTINGS
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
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
                _buildSettingButton(Icons.add_a_photo_outlined, 'PHOTO'),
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
