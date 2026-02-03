import 'package:excavator_app/components/background_panel.dart';
import 'package:flutter/material.dart';

class HomeLeftSliderControl extends StatefulWidget {
  const HomeLeftSliderControl({super.key});

  @override
  State<HomeLeftSliderControl> createState() => _HomeLeftSliderControlState();
}

class _HomeLeftSliderControlState extends State<HomeLeftSliderControl> {
  double volume = 0.0;
  final int divisions = 10; // 从-5到5，共11个档位（包括0）
  final double min = -5.0;
  final double max = 5.0;

  // 将值snap到最近的档位
  double _snapToDivision(double value) {
    final double step = (max - min) / divisions;
    final double snapped = (value / step).round() * step;
    return snapped.clamp(min, max);
  }

  @override
  Widget build(BuildContext context) {
    return BackgroundPanel(
      margin: EdgeInsets.only(left: 10.0, right: 10.0, bottom: 5),
      child: Container(
        margin: EdgeInsets.only(top: 10.0, bottom: 14),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Column(
              children: [
                Text(
                  'MAX',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                RotatedBox(
                  quarterTurns: 3,
                  child: SizedBox(
                    child: SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        // 轨道颜色
                        inactiveTrackColor: const Color(0xFF1A1A1A), // 碳黑色
                        activeTrackColor: const Color(0xFFFFEB3B), // 亮黄色
                        // 滑块颜色
                        thumbColor: const Color.fromARGB(255, 117, 117, 117),
                        // 自定义滑块形状：圆角方形，中间有黄线
                        thumbShape: const _CustomThumbShape(),
                        // 自定义轨道形状：显示刻度并高亮当前档位
                        trackShape: _CustomTrackShape(
                          divisions: divisions,
                          min: min,
                          max: max,
                          currentValue: volume,
                        ),
                        // 轨道高度
                        trackHeight: 18.0,
                      ),
                      child: Slider(
                        min: min,
                        max: max,
                        value: volume,
                        divisions: divisions,
                        onChanged: (double value) {
                          // 实现档位阻尼感：snap到最近的档位
                          final double snappedValue = _snapToDivision(value);
                          setState(() {
                            volume = snappedValue;
                          });
                        },
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'LEFT TRACK',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            Column(
              children: [
                Text(
                  'MAX',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),

                RotatedBox(
                  quarterTurns: 3,
                  child: SizedBox(
                    child: SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        // 轨道颜色
                        inactiveTrackColor: const Color(0xFF1A1A1A), // 碳黑色
                        activeTrackColor: const Color(0xFFFFEB3B), // 亮黄色
                        // 滑块颜色
                        thumbColor: const Color.fromARGB(255, 117, 117, 117),
                        // 自定义滑块形状：圆角方形，中间有黄线
                        thumbShape: const _CustomThumbShape(),
                        // 自定义轨道形状：显示刻度并高亮当前档位
                        trackShape: _CustomTrackShape(
                          divisions: divisions,
                          min: min,
                          max: max,
                          currentValue: volume,
                        ),
                        // 轨道高度
                        trackHeight: 18.0,
                      ),
                      child: Slider(
                        min: min,
                        max: max,
                        value: volume,
                        divisions: divisions,
                        onChanged: (double value) {
                          // 实现档位阻尼感：snap到最近的档位
                          final double snappedValue = _snapToDivision(value);
                          setState(() {
                            volume = snappedValue;
                          });
                        },
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'RIGHT TRACK',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// 自定义滑块形状：圆角方形，中间有黄线
class _CustomThumbShape extends SliderComponentShape {
  const _CustomThumbShape();

  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) {
    return const Size(10, 10);
  }

  @override
  void paint(
    PaintingContext context,
    Offset center, {
    required Animation<double> activationAnimation,
    required Animation<double> enableAnimation,
    required bool isDiscrete,
    required TextPainter labelPainter,
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required TextDirection textDirection,
    required double value,
    required double textScaleFactor,
    required Size sizeWithOverflow,
  }) {
    final Canvas canvas = context.canvas;
    final Paint paint = Paint()
      ..color = sliderTheme.thumbColor ?? const Color.fromARGB(255, 69, 69, 69)
      ..style = PaintingStyle.fill;

    // 绘制圆角方形滑块（6px radius）
    final RRect rrect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: center, width: 20, height: 35),
      const Radius.circular(6),
    );
    canvas.drawRRect(rrect, paint);

    // 绘制中间的黄线（加长到约16px高度）
    final Paint linePaint = Paint()
      ..color = const Color(0xFFFFEB3B)
      ..strokeWidth = 3.0
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    canvas.drawLine(
      Offset(center.dx, center.dy - 8),
      Offset(center.dx, center.dy + 8),
      linePaint,
    );
  }
}

// 自定义轨道形状：显示刻度并高亮当前档位
class _CustomTrackShape extends SliderTrackShape {
  final int divisions;
  final double min;
  final double max;
  final double currentValue;

  const _CustomTrackShape({
    required this.divisions,
    required this.min,
    required this.max,
    required this.currentValue,
  });

  @override
  void paint(
    PaintingContext context,
    Offset offset, {
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required Animation<double> enableAnimation,
    required TextDirection textDirection,
    required Offset thumbCenter,
    Offset? secondaryOffset,
    bool isDiscrete = false,
    bool isEnabled = false,
    double additionalActiveTrackHeight = 2,
  }) {
    final Canvas canvas = context.canvas;
    final Rect trackRect = getPreferredRect(
      parentBox: parentBox,
      offset: offset,
      sliderTheme: sliderTheme,
      isEnabled: isEnabled,
      isDiscrete: isDiscrete,
    );

    // 计算轨道中心Y坐标，确保进度条在中间
    final double trackCenterY = trackRect.center.dy;
    final double trackHeight = trackRect.height;
    final double progressBarHeight = trackHeight * 0.6; // 进度条高度为轨道的60%

    // 绘制凹陷轨道背景（带阴影效果）
    // 增加轨道高度，让它绘制得更高一些
    // 轨道背景需要延伸到两端（包括留出的空间），所以需要扩展绘制区域
    final double tickMargin = 15.0;
    final double extraHeight = 2.0; // 额外增加的高度
    final double adjustedTrackHeight = trackHeight + extraHeight;
    // 轨道背景向左扩展，覆盖整个视觉区域
    final RRect trackRRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        trackRect.left - tickMargin, // 向左扩展
        trackRect.top - extraHeight / 2, // 向上扩展，保持居中
        trackRect.width + (tickMargin * 2), // 向右扩展，覆盖整个区域
        adjustedTrackHeight,
      ),
      Radius.circular(adjustedTrackHeight / 2),
    );

    // 绘制凹陷轨道背景（碳黑色）
    final Paint inactivePaint = Paint()
      ..color = sliderTheme.inactiveTrackColor ?? const Color(0xFF1A1A1A)
      ..style = PaintingStyle.fill;
    canvas.drawRRect(trackRRect, inactivePaint);

    // 绘制凹陷阴影效果：上边缘深色阴影，下边缘高光
    // 上边缘阴影（模拟凹陷的上边缘）
    final Paint topShadowPaint = Paint()
      ..color = Colors.black.withOpacity(0.4)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 0.5);
    canvas.drawLine(
      Offset(trackRRect.left + adjustedTrackHeight / 2, trackRRect.top + 1),
      Offset(trackRRect.right - adjustedTrackHeight / 2, trackRRect.top + 1),
      topShadowPaint,
    );

    // 下边缘高光（模拟凹陷的下边缘）
    final Paint bottomHighlightPaint = Paint()
      ..color = Colors.white.withOpacity(0.15)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;
    canvas.drawLine(
      Offset(trackRRect.left + adjustedTrackHeight / 2, trackRRect.bottom - 1),
      Offset(trackRRect.right - adjustedTrackHeight / 2, trackRRect.bottom - 1),
      bottomHighlightPaint,
    );

    // 绘制活动轨道（亮黄色进度条，在中间被包裹）
    // 进度条基于缩短后的轨道计算
    final double progressWidth = thumbCenter.dx - trackRect.left;
    if (progressWidth > 0) {
      final RRect progressRRect = RRect.fromRectAndRadius(
        Rect.fromLTWH(
          trackRect.left - 8,
          trackCenterY - progressBarHeight / 2,
          progressWidth,
          progressBarHeight,
        ),
        Radius.circular(progressBarHeight / 3),
      );
      final Paint activePaint = Paint()
        ..color = sliderTheme.activeTrackColor ?? const Color(0xFFFFEB3B)
        ..style = PaintingStyle.fill;
      canvas.drawRRect(progressRRect, activePaint);
    }

    // 绘制刻度条
    final double step = (max - min) / divisions;
    final Paint tickPaint = Paint()
      ..strokeWidth = 2.0
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    for (int i = 0; i <= divisions; i++) {
      final double tickValue = min + (i * step);
      // 基于轨道宽度计算刻度位置（轨道已经缩短了，所以刻度会自动对齐）
      final double tickPosition =
          trackRect.left + ((tickValue - min) / (max - min)) * trackRect.width;

      // 判断是否是两端或当前档位
      final bool isFirstTick = i == 0;
      final bool isLastTick = i == divisions;
      final bool isCurrentTick = (tickValue - currentValue).abs() < 0.01;
      final bool isLongTick = isFirstTick || isLastTick || isCurrentTick;

      // 设置刻度颜色
      tickPaint.color = isCurrentTick
          ? const Color(0xFFFFEB3B) // 当前档位：亮黄色
          : const Color.fromRGBO(
              255,
              255,
              255,
              1,
            ).withOpacity(0.5); // 其他档位：半透明白色

      // 根据类型设置刻度长度
      final double tickLength = isLongTick ? 8 : 3; // 长刻度12px，短刻度1.5px

      // 绘制刻度线（从轨道向上延伸）
      canvas.drawLine(
        Offset(tickPosition, trackRect.top - tickLength - 10),
        Offset(tickPosition, trackRect.top - 8),
        tickPaint,
      );
    }
  }

  @override
  Rect getPreferredRect({
    required RenderBox parentBox,
    Offset offset = Offset.zero,
    required SliderThemeData sliderTheme,
    bool isEnabled = false,
    bool isDiscrete = false,
  }) {
    final double trackHeight = sliderTheme.trackHeight ?? 2.0;
    // 缩短轨道宽度，两端各留出空间，对应刻度区域
    final double tickMargin = 15.0;
    final double trackLeft = offset.dx + tickMargin;
    final double trackTop =
        offset.dy + (parentBox.size.height - trackHeight) / 2;
    final double trackWidth = parentBox.size.width - (tickMargin * 2);
    return Rect.fromLTWH(trackLeft, trackTop, trackWidth, trackHeight);
  }
}
