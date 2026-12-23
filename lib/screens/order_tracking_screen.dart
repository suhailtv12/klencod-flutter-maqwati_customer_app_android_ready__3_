import 'package:flutter/material.dart';
import '../models/order.dart';
import '../theme/app_theme.dart';
import '../widgets/brand_pattern.dart';

class OrderTrackingScreen extends StatelessWidget {
  final CustomerOrder order;

  const OrderTrackingScreen({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تفاصيل الطلب'),
        actions: [
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('جاري تحويلك للدعم الفني للطلب...'),
                  backgroundColor: AppColors.emerald,
                ),
              );
            },
            icon: const Icon(Icons.headset_mic_rounded, color: AppColors.emerald),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Visual route map matching mockup
            Container(
              height: 220,
              width: double.infinity,
              color: const Color(0xFFE7F3EC),
              child: CustomPaint(
                painter: _DeliveryRouteMapPainter(),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // Status & 4-step tracker card
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 52,
                              height: 52,
                              decoration: const BoxDecoration(
                                color: AppColors.emerald,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.delivery_dining_rounded,
                                color: Colors.white,
                                size: 28,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    order.status.headline,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w900,
                                      color: AppColors.deepForest,
                                    ),
                                  ),
                                  Text(
                                    order.status == OrderStatus.delivered
                                        ? 'شكراً لاستخدامك مقوتي'
                                        : 'سيصل خلال ${order.etaMinutes} دقيقة',
                                    style: const TextStyle(
                                      color: AppColors.textSecondary,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),
                        Row(
                          children: List.generate(OrderStatus.values.length, (i) {
                            final step = OrderStatus.values[i];
                            final reached = i <= order.status.stepIndex;
                            return Expanded(
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      if (i > 0)
                                        Expanded(
                                          child: Container(
                                            height: 3,
                                            color: reached ? AppColors.emerald : AppColors.border,
                                          ),
                                        ),
                                      Container(
                                        width: 24,
                                        height: 24,
                                        decoration: BoxDecoration(
                                          color: reached ? AppColors.emerald : Colors.white,
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: reached ? AppColors.emerald : AppColors.border,
                                            width: 2,
                                          ),
                                        ),
                                        child: Icon(
                                          Icons.check,
                                          size: 14,
                                          color: reached ? Colors.white : Colors.transparent,
                                        ),
                                      ),
                                      if (i < OrderStatus.values.length - 1)
                                        Expanded(
                                          child: Container(
                                            height: 3,
                                            color: i < order.status.stepIndex
                                                ? AppColors.emerald
                                                : AppColors.border,
                                          ),
                                        ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    step.label,
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: reached ? FontWeight.w800 : FontWeight.w500,
                                      color: reached
                                          ? AppColors.deepForest
                                          : AppColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Driver card matching mockup
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: const BoxDecoration(
                            color: AppColors.softMint,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.person_rounded, color: AppColors.emerald, size: 28),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                order.driver.name,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.deepForest,
                                ),
                              ),
                              Row(
                                children: [
                                  const Icon(Icons.star_rounded, color: AppColors.gold, size: 16),
                                  const SizedBox(width: 4),
                                  Text(
                                    '${order.driver.rating} • ${order.driver.vehicle}',
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        _CircleAction(icon: Icons.call_rounded, color: AppColors.emerald),
                        const SizedBox(width: 8),
                        _CircleAction(icon: Icons.chat_bubble_rounded, color: AppColors.freshGreen),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Order info card matching mockup
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'معلومات الطلب',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w900,
                                  color: AppColors.deepForest,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text('رقم الطلب: ${order.orderNumber}',
                                  style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                              const SizedBox(height: 4),
                              Text('طريقة الدفع: ${order.paymentMethod}',
                                  style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                              const SizedBox(height: 4),
                              Text('المجموع: ${formatYer(order.total)}',
                                  style: const TextStyle(
                                    color: AppColors.emerald,
                                    fontWeight: FontWeight.w900,
                                    fontSize: 14,
                                  )),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        const SizedBox(
                          width: 78,
                          child: QatBasketVisual(height: 76),
                        ),
                      ],
                    ),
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

class _CircleAction extends StatelessWidget {
  final IconData icon;
  final Color color;

  const _CircleAction({required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: AppColors.softMint,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: color, size: 20),
    );
  }
}

class _DeliveryRouteMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final roadPaint = Paint()
      ..color = Colors.white
      ..strokeWidth = 14
      ..style = PaintingStyle.stroke;

    // Stylized city grid roads
    canvas.drawLine(Offset(0, size.height * 0.35), Offset(size.width, size.height * 0.25), roadPaint);
    canvas.drawLine(Offset(0, size.height * 0.72), Offset(size.width, size.height * 0.60), roadPaint);
    canvas.drawLine(Offset(size.width * 0.25, 0), Offset(size.width * 0.42, size.height), roadPaint);
    canvas.drawLine(Offset(size.width * 0.68, 0), Offset(size.width * 0.56, size.height), roadPaint);

    // Emerald route path
    final routePath = Path()
      ..moveTo(size.width * 0.16, size.height * 0.70)
      ..cubicTo(
        size.width * 0.38,
        size.height * 0.65,
        size.width * 0.55,
        size.height * 0.28,
        size.width * 0.80,
        size.height * 0.30,
      );

    final routePaint = Paint()
      ..color = AppColors.emerald
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    canvas.drawPath(routePath, routePaint);

    // Start pin (green)
    canvas.drawCircle(Offset(size.width * 0.16, size.height * 0.70), 12, Paint()..color = AppColors.emerald);
    canvas.drawCircle(Offset(size.width * 0.16, size.height * 0.70), 5, Paint()..color = Colors.white);

    // Driver dot (lime accent)
    canvas.drawCircle(Offset(size.width * 0.48, size.height * 0.48), 14, Paint()..color = AppColors.limeAccent);
    canvas.drawCircle(Offset(size.width * 0.48, size.height * 0.48), 7, Paint()..color = AppColors.deepForest);

    // Destination pin (red)
    canvas.drawCircle(Offset(size.width * 0.80, size.height * 0.30), 13, Paint()..color = AppColors.danger);
    canvas.drawCircle(Offset(size.width * 0.80, size.height * 0.30), 5, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
