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
    return Container(
      margin: const EdgeInsets.only(
        bottom: 5.0,
        left: 10.0,
        right: 10.0,
        top: 5.0,
      ),
      padding: const EdgeInsets.only(bottom: 5.0, left: 12.0, right: 12.0),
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
