import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:health_data_hub/core/constants/icon_manager.dart';
import 'package:health_data_hub/core/theme/foundations/colors/app_colors.dart';
import 'package:health_data_hub/core/theme/foundations/typography/app_typography.dart';

class BloodVitalsCards extends StatelessWidget {
  const BloodVitalsCards({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          Expanded(
            child: _vitalCard(
              icon: IconManager.bloodSugar,
              title: "Blood Sugar",
              value: "80",
              unit: " mg / dL",
              lightColor: AppColors.bloodSugarCardLight,
              darkColor: AppColors.bloodSugarCardDark,
              borderColor: AppColors.bloodSugarCardBorder,
              iconBoxColor: AppColors.bloodSugarIconBox,
              chipColor: AppColors.bloodSugarChip,
              waveColor: AppColors.bloodSugarWave,
              waveLineColor: AppColors.bloodSugarWaveLine,
              wavePoints: const [
                Offset(0, 0.68),
                Offset(0.12, 0.36),
                Offset(0.28, 0.6),
                Offset(0.42, 0.3),
                Offset(0.56, 0.6),
                Offset(0.72, 0.24),
                Offset(0.88, 0.52),
                Offset(1, 0.36),
              ],
            ),
          ),
          const Gap(13),
          Expanded(
            child: _vitalCard(
              icon: IconManager.bloodPressure,
              title: "Blood\nPressure",
              value: "102",
              unit: " / 72 mmhg",
              lightColor: AppColors.bloodPressureCardLight,
              darkColor: AppColors.bloodPressureCardDark,
              borderColor: AppColors.bloodPressureCardBorder,
              iconBoxColor: AppColors.bloodPressureIconBox,
              chipColor: AppColors.bloodPressureChip,
              waveColor: AppColors.bloodPressureWave,
              waveLineColor: AppColors.bloodPressureWaveLine,
              wavePoints: const [
                Offset(0, 0.58),
                Offset(0.15, 0.3),
                Offset(0.3, 0.48),
                Offset(0.45, 0.62),
                Offset(0.6, 0.26),
                Offset(0.78, 0.22),
                Offset(0.9, 0.42),
                Offset(1, 0.3),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _vitalCard({
    required String icon,
    required String title,
    required String value,
    required String unit,
    required Color lightColor,
    required Color darkColor,
    required Color borderColor,
    required Color iconBoxColor,
    required Color chipColor,
    required Color waveColor,
    required Color waveLineColor,
    required List<Offset> wavePoints,
  }) {
    return AspectRatio(
      aspectRatio: 181 / 206,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [lightColor, darkColor],
            stops: const [0, 0.48],
          ),
          border: Border.all(color: borderColor.withValues(alpha: 0.75)),
          borderRadius: BorderRadius.circular(14),
        ),
        clipBehavior: Clip.antiAlias,
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Stack(
              children: [
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  height: constraints.maxHeight * 0.31,
                  child: CustomPaint(
                    painter: _WavePainter(
                      points: wavePoints,
                      color: waveColor,
                      lineColor: waveLineColor,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(14, 14, 14, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: iconBoxColor,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: SvgPicture.asset(icon, height: 26),
                          ),
                          const Gap(12),
                          Expanded(
                            child: Text(
                              title,
                              style: AppTypography.spaceGroteskBold.copyWith(
                                fontSize: 14,
                                height: 1.3,
                                color: AppColors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const Gap(20),
                      Text.rich(
                        TextSpan(
                          text: value,
                          style: AppTypography.exo2Regular.copyWith(
                            fontSize: 26,
                            height: 1,
                            color: AppColors.white,
                          ),
                          children: [
                            TextSpan(
                              text: unit,
                              style: AppTypography.spaceGroteskRegular
                                  .copyWith(
                                    fontSize: 12,
                                    color: AppColors.bloodUnitText,
                                  ),
                            ),
                          ],
                        ),
                      ),
                      const Gap(13),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 11,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: chipColor,
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Text(
                          "Normal",
                          style: AppTypography.spaceGroteskRegular.copyWith(
                            fontSize: 10.5,
                            height: 1,
                            color: AppColors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _WavePainter extends CustomPainter {
  const _WavePainter({
    required this.points,
    required this.color,
    required this.lineColor,
  });

  final List<Offset> points;
  final Color color;
  final Color lineColor;

  Path _wavePath(Size size) {
    final List<Offset> scaled = [
      for (final Offset p in points) Offset(p.dx * size.width, p.dy * size.height),
    ];
    final Path path = Path()..moveTo(scaled.first.dx, scaled.first.dy);
    for (int i = 1; i < scaled.length; i++) {
      final Offset prev = scaled[i - 1];
      final Offset next = scaled[i];
      final double midX = (prev.dx + next.dx) / 2;
      path.cubicTo(midX, prev.dy, midX, next.dy, next.dx, next.dy);
    }
    return path;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final Path line = _wavePath(size);
    final Path fill = Path.from(line)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(
      fill,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            color.withValues(alpha: 0.9),
            color.withValues(alpha: 0.05),
          ],
        ).createShader(Offset.zero & size),
    );

    canvas.save();
    canvas.clipPath(fill);
    canvas.translate(0, size.height * 0.16);
    canvas.drawPath(
      line,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4
        ..strokeCap = StrokeCap.round
        ..color = lineColor,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _WavePainter oldDelegate) {
    return oldDelegate.points != points ||
        oldDelegate.color != color ||
        oldDelegate.lineColor != lineColor;
  }
}
