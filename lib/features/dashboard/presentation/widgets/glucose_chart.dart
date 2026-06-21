import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';

class GlucoseChart extends StatelessWidget {
  const GlucoseChart({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Glucose Evolution',
                    style: AppTextStyles.headlineSm.copyWith(
                      color: AppColors.onSurface,
                    ),
                  ),
                  Text(
                    '7-day trend analysis',
                    style: AppTextStyles.labelSm.copyWith(
                      color: AppColors.outline,
                    ),
                  ),
                ],
              ),
              Icon(
                Icons.more_vert,
                color: AppColors.outline,
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 150,
            width: double.infinity,
            child: CustomPaint(
              painter: _GlucoseChartPainter(),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildDayLabel('Mon'),
              _buildDayLabel('Tue'),
              _buildDayLabel('Wed'),
              _buildDayLabel('Thu'),
              _buildDayLabel('Fri'),
              _buildDayLabel('Sat'),
              _buildDayLabel('Sun'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDayLabel(String day) {
    return Text(
      day,
      style: AppTextStyles.labelSm.copyWith(
        color: AppColors.outline,
      ),
    );
  }
}

class _GlucoseChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final width = size.width;
    final height = size.height;

    // Données du graphique (valeurs normalisées 0-1)
    // Valeurs réelles : 120, 80, 100, 60, 90, 40, 40
    final dataPoints = [
      Offset(0, 0.8),      // 120
      Offset(0.167, 0.53), // 80
      Offset(0.333, 0.67), // 100
      Offset(0.5, 0.40),   // 60
      Offset(0.667, 0.60), // 90
      Offset(0.833, 0.27), // 40
      Offset(1.0, 0.27),   // 40
    ];

    // Lignes de la grille
    final gridPaint = Paint()
      ..color = AppColors.outlineVariant
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    for (int i = 0; i <= 3; i++) {
      final y = (height / 3) * i;
      if (i < 3) {
        // Ligne pointillée
        final dashPath = Path()
          ..moveTo(0, y)
          ..lineTo(width, y);
        canvas.drawPath(dashPath, gridPaint);
      } else {
        // Ligne pleine en bas
        final solidPaint = Paint()
          ..color = AppColors.outlineVariant
          ..strokeWidth = 2
          ..style = PaintingStyle.stroke;
        canvas.drawLine(Offset(0, y), Offset(width, y), solidPaint);
      }
    }

    // Convertir les points en coordonnées réelles
    final points = dataPoints.map((p) {
      return Offset(p.dx * width, p.dy * height);
    }).toList();

    // Aire sous la courbe avec dégradé
    final gradientPaint = Paint()
      ..style = PaintingStyle.fill
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          AppColors.primaryContainer.withOpacity(0.3),
          AppColors.primaryContainer.withOpacity(0.0),
        ],
      ).createShader(Rect.fromLTWH(0, 0, width, height));

    final areaPath = Path()
      ..moveTo(points[0].dx, points[0].dy);

    for (int i = 1; i < points.length; i++) {
      final p0 = points[i - 1];
      final p1 = points[i];
      final cp0 = Offset(
        p0.dx + (p1.dx - p0.dx) * 0.5,
        p0.dy,
      );
      final cp1 = Offset(
        p1.dx - (p1.dx - p0.dx) * 0.5,
        p1.dy,
      );
      areaPath.cubicTo(cp0.dx, cp0.dy, cp1.dx, cp1.dy, p1.dx, p1.dy);
    }

    areaPath.lineTo(width, height);
    areaPath.lineTo(0, height);
    areaPath.close();
    canvas.drawPath(areaPath, gradientPaint);

    // Ligne principale
    final linePaint = Paint()
      ..color = AppColors.primaryContainer
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final linePath = Path()
      ..moveTo(points[0].dx, points[0].dy);

    for (int i = 1; i < points.length; i++) {
      final p0 = points[i - 1];
      final p1 = points[i];
      final cp0 = Offset(
        p0.dx + (p1.dx - p0.dx) * 0.5,
        p0.dy,
      );
      final cp1 = Offset(
        p1.dx - (p1.dx - p0.dx) * 0.5,
        p1.dy,
      );
      linePath.cubicTo(cp0.dx, cp0.dy, cp1.dx, cp1.dy, p1.dx, p1.dy);
    }

    canvas.drawPath(linePath, linePaint);

    // Points de données avec bordure blanche
    final pointBorderPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final pointPaint = Paint()
      ..color = AppColors.primaryContainer
      ..style = PaintingStyle.fill;

    for (final p in points) {
      // Bordure blanche
      canvas.drawCircle(p, 6, pointBorderPaint);
      // Point bleu
      canvas.drawCircle(p, 4, pointPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}