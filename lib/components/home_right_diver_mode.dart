import 'package:excavator_app/components/background_panel.dart';
import 'package:excavator_app/components/circular_knob_control.dart';
import 'package:flutter/material.dart';

class HomeRightDiverMode extends StatefulWidget {
  const HomeRightDiverMode({super.key});

  @override
  State<HomeRightDiverMode> createState() => _HomeRightDiverModeState();
}

class _HomeRightDiverModeState extends State<HomeRightDiverMode> {
  double bucketHeight = 2.5;

  @override
  Widget build(BuildContext context) {
    return BackgroundPanel(
      margin: const EdgeInsets.only(bottom: 5.0, top: 5.0),
      padding: const EdgeInsets.only(left: 12.0, right: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // BUCKET CONTROL
          CircularKnobControl(
            label: 'BUCKET CONTROL',
            valueLabel: 'HEIGHT',
            value: '${bucketHeight.toStringAsFixed(1)}M',
            icon: Icons.inventory_2,
            minValue: 0.0,
            maxValue: 5.0,
            currentValue: bucketHeight,
            onChanged: (value) {
              setState(() {
                bucketHeight = value;
              });
            },
          ),
        ],
      ),
    );
  }
}
