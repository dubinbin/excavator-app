import 'package:flutter/material.dart';

class HomeLeftEmergency extends StatelessWidget {
  const HomeLeftEmergency({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      margin: const EdgeInsets.only(top: 5.0, left: 5.0, right: 5.0),
      decoration: BoxDecoration(
        color: const Color.fromARGB(189, 0, 0, 0),
        border: Border.all(
          color: const Color.fromARGB(255, 227, 41, 41),
          width: 3.0,
          style: BorderStyle.solid,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color.fromARGB(170, 254, 69, 69),
            blurRadius: 20.0,
            offset: const Offset(-1, -1),
          ),
        ],
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Container(
        padding: const EdgeInsets.only(
          left: 10.0,
          right: 10.0,
          top: 3.0,
          bottom: 3.0,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: () {},
              child: Row(
                children: [
                  Image.asset('assets/stop.png', width: 16.0, height: 16.0),
                  const SizedBox(width: 10.0),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        'EMERGENCY STOP',
                        style: TextStyle(
                          fontSize: 10.0,
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
