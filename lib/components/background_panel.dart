import 'package:flutter/material.dart';

/// 带背景图片和四个角落钉子的容器组件
///
/// 使用示例：
/// ```dart
/// BackgroundPanel(
///   child: Column(
///     children: [
///       Text('内容'),
///     ],
///   ),
/// )
/// ```
class BackgroundPanel extends StatelessWidget {
  /// 子组件内容
  final Widget child;

  /// 外边距
  final EdgeInsetsGeometry? margin;

  /// 内边距
  final EdgeInsetsGeometry? padding;

  /// 圆角半径
  final double borderRadius;

  /// 阴影配置
  final List<BoxShadow>? boxShadow;

  /// 钉子距离边缘的距离
  final double nailMargin;

  /// 钉子的大小
  final double nailSize;

  /// 是否显示钉子
  final bool showNails;

  const BackgroundPanel({
    super.key,
    required this.child,
    this.margin,
    this.padding,
    this.borderRadius = 15.0,
    this.boxShadow,
    this.nailMargin = 8.0,
    this.nailSize = 12.0,
    this.showNails = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      padding: padding,
      decoration: BoxDecoration(
        color: const Color.fromARGB(0, 42, 42, 42),
        boxShadow:
            boxShadow ??
            [
              BoxShadow(
                color: const Color.fromARGB(255, 0, 0, 0),
                blurRadius: 15.0,
                offset: const Offset(5, 10),
              ),
            ],
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Stack(
              children: [
                // 背景图片
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('assets/bg.png'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                // 四个角落的钉子
                if (showNails) ..._buildNails(),
                // 内容层
                child,
              ],
            );
          },
        ),
      ),
    );
  }

  /// 构建四个角落的钉子
  List<Widget> _buildNails() {
    return [
      // 左上角钉子
      Positioned(
        left: nailMargin,
        top: nailMargin,
        child: Image.asset(
          'assets/dingzi.png',
          width: nailSize,
          height: nailSize,
        ),
      ),
      // 右上角钉子
      Positioned(
        right: nailMargin,
        top: nailMargin,
        child: Image.asset(
          'assets/dingzi.png',
          width: nailSize,
          height: nailSize,
        ),
      ),
      // 左下角钉子
      Positioned(
        left: nailMargin,
        bottom: nailMargin,
        child: Image.asset(
          'assets/dingzi.png',
          width: nailSize,
          height: nailSize,
        ),
      ),
      // 右下角钉子
      Positioned(
        right: nailMargin,
        bottom: nailMargin,
        child: Image.asset(
          'assets/dingzi.png',
          width: nailSize,
          height: nailSize,
        ),
      ),
    ];
  }
}
