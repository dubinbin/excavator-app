import 'package:flutter/material.dart';

class CircularKnobControl extends StatefulWidget {
  final String label;
  final String valueLabel;
  final String value;
  final IconData icon;
  final double minValue;
  final double maxValue;
  final double currentValue;
  final ValueChanged<double>? onChanged;

  const CircularKnobControl({
    super.key,
    required this.label,
    required this.valueLabel,
    required this.value,
    required this.icon,
    this.minValue = 0.0,
    this.maxValue = 360.0,
    this.currentValue = 0.0,
    this.onChanged,
  });

  @override
  State<CircularKnobControl> createState() => _CircularKnobControlState();
}

class _CircularKnobControlState extends State<CircularKnobControl> {
  final GlobalKey _knobKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(widget.icon, color: const Color(0xFFFFEB3B), size: 20),
              const SizedBox(width: 8),
              Text(
                widget.label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Stack(
            alignment: Alignment.center,
            children: [
              // 外圈黄色发光环
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFFFEB3B).withOpacity(0.5),
                      blurRadius: 20,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFFFFEB3B),
                      width: 3,
                    ),
                  ),
                ),
              ),
              // 内部金属质感圆形
              GestureDetector(
                onPanUpdate: (details) {
                  final RenderBox? box =
                      _knobKey.currentContext?.findRenderObject() as RenderBox?;
                  if (box == null) return;

                  final Offset localPosition = box.globalToLocal(
                    details.globalPosition,
                  );
                  final Offset center = Offset(
                    box.size.width / 2,
                    box.size.height / 2,
                  );
                  final Offset delta = localPosition - center;

                  // 计算角度（atan2返回-π到π，转换为0到2π）
                  double angle = delta.direction;
                  if (angle < 0) angle += 2 * 3.14159;

                  // 转换为0-360度，然后映射到值范围
                  double degrees = (angle * 180 / 3.14159);
                  final double normalizedValue =
                      (degrees / 360) * (widget.maxValue - widget.minValue) +
                      widget.minValue;
                  final double clampedValue = normalizedValue.clamp(
                    widget.minValue,
                    widget.maxValue,
                  );

                  widget.onChanged?.call(clampedValue);
                },
                child: Container(
                  key: _knobKey,
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Colors.grey[800]!,
                        Colors.grey[900]!,
                        Colors.black,
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.5),
                        blurRadius: 10,
                        offset: const Offset(2, 2),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFFFEB3B),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          // const SizedBox(height: 12),
          // Text(
          //   '${widget.valueLabel}: ${widget.value}',
          //   style: const TextStyle(color: Colors.white, fontSize: 14),
          // ),
        ],
      ),
    );
  }
}
