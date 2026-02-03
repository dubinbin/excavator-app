import 'package:excavator_app/components/home_right_diver_mode.dart';
import 'package:excavator_app/components/home_right_info.dart';
import 'package:excavator_app/components/home_right_operation.dart';
import 'package:flutter/material.dart';

class HomeRightControlPanel extends StatefulWidget {
  const HomeRightControlPanel({super.key});

  @override
  State<HomeRightControlPanel> createState() => _HomeRightControlPanelState();
}

class _HomeRightControlPanelState extends State<HomeRightControlPanel> {
  double volume = 0.5;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Column(
        children: [
          SizedBox(height: 10),
          HomeRightInfo(),
          HomeRightDiverMode(),
          HomeRightOperation(),
        ],
      ),
    );
  }
}
