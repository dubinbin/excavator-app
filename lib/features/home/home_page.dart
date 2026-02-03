import 'package:excavator_app/components/header_message_box.dart';
import 'package:excavator_app/components/home_appbar_connect.dart';
import 'package:excavator_app/components/home_left_emergency.dart';
import 'package:excavator_app/components/home_left_status.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:signals_flutter/signals_flutter.dart';
import 'package:excavator_app/components/home_left_control_panel.dart';
import 'package:excavator_app/components/home_right_control_panel.dart';
import 'package:excavator_app/components/home_middle_control_panel.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Watch.builder(
      builder: (_) => Scaffold(
        backgroundColor: const Color.fromARGB(255, 32, 32, 32),
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(255, 32, 32, 32),
          elevation: 0,
          title: LayoutBuilder(
            builder: (context, constraints) {
              return SizedBox(
                width: constraints.maxWidth,
                height: kToolbarHeight,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    // 左侧内容
                    Positioned(
                      left: 0,
                      top: 0,
                      bottom: 0,
                      child: Center(
                        child: Row(
                          children: [
                            Image.asset(
                              'assets/logo.png',
                              width: 25,
                              height: 25,
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              'Smart Excavator',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    // 中间内容（绝对居中）
                    Positioned(
                      left: 0,
                      right: 0,
                      top: 0,
                      bottom: 0,
                      child: Center(child: HeaderMessageBox()),
                    ),
                    // 右侧内容
                    Positioned(
                      right: 0,
                      top: 0,
                      bottom: 0,
                      child: Center(
                        child: Row(
                          children: [
                            HomeAppbarConnect(),
                            HomeLeftStatus(),
                            HomeLeftEmergency(),
                            IconButton(
                              icon: const Icon(
                                Icons.settings,
                                color: Colors.white,
                              ),
                              onPressed: () {
                                context.push('/setting');
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        body: SafeArea(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(flex: 1, child: HomeLeftControlPanel()),
              Expanded(flex: 2, child: HomeMiddleControlPanel()),
              Expanded(flex: 1, child: HomeRightControlPanel()),
            ],
          ),
        ),
      ),
    );
  }
}
