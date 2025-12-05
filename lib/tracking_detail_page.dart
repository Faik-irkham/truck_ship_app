import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TrackingDetailPage extends StatelessWidget {
  final String trackingCode;
  final String pickupLocation;
  final String deliverTo;
  final String partnerName;
  final String date;
  final String avatarAsset;
  final String boxAsset;

  const TrackingDetailPage({
    super.key,
    required this.trackingCode,
    required this.pickupLocation,
    required this.deliverTo,
    required this.partnerName,
    required this.date,
    this.avatarAsset = 'assets/avatar.jpg',
    this.boxAsset = 'assets/box.png',
  });

  @override
  Widget build(BuildContext context) {
    final radius = 20.0;
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F9),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // Top map-like area
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.44,
              child: Stack(
                children: [
                  // placeholder for map background (use image or colored pattern)
                  Positioned.fill(
                    child: Container(
                      color: const Color(0xFFF1F3F6),
                      child: Center(
                        // simple decorative map line image could go here; keep placeholder
                        child: Opacity(
                          opacity: 0.6,
                          child: Image.asset(
                            'assets/ship_tr.jpg',
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        ),
                      ),
                    ),
                  ),

                  // top back button & title
                  Positioned(
                    left: 12,
                    top: 12,
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back_ios_new, size: 18),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 0,
                    right: 0,
                    top: 16,
                    child: Center(
                      child: Text(
                        'Tracking Shipment',
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),

                  // decorative route + nodes (simple representation)
                  // You can replace with a custom painter or svg for more precision.
                  Positioned(
                    left: 24,
                    right: 24,
                    top: 80,
                    bottom: 24,
                    child: IgnorePointer(
                      ignoring: true,
                      child: CustomPaint(
                        painter: _RoutePainter(),
                        child: Container(),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // bottom panel (rounded white card) overlapping the map
            Expanded(
              child: Container(
                transform: Matrix4.translationValues(0, -28, 0),
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Column(
                  children: [
                    Container(
                      // the main card
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(radius),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.06),
                            blurRadius: 18,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
                        child: Column(
                          children: [
                            // top row: avatar, name, contact actions
                            Row(
                              children: [
                                ClipOval(
                                  child: Image.asset(
                                    avatarAsset,
                                    width: 52,
                                    height: 52,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        partnerName,
                                        style: GoogleFonts.poppins(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        'Delivery Partner',
                                        style: GoogleFonts.poppins(
                                          fontSize: 12,
                                          color: Colors.grey[600],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                // chat and call buttons
                                Container(
                                  margin: const EdgeInsets.only(right: 8),
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    color: Colors.grey[100],
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.chat_bubble_outline,
                                    size: 18,
                                  ),
                                ),
                                Container(
                                  width: 48,
                                  height: 48,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFE9E0FF),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.call,
                                    color: Color(0xFF6B21A8),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 12),

                            // tracking code row and date
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    trackingCode,
                                    style: GoogleFonts.poppins(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                Text(
                                  date,
                                  style: GoogleFonts.poppins(
                                    fontSize: 13,
                                    color: Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 12),

                            // pickup / deliver list with timeline dots + illustration to the right
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // timeline column
                                Column(
                                  children: [
                                    _dot(Colors.black),
                                    Container(
                                      width: 2,
                                      height: 40,
                                      color: Colors.black12,
                                    ),
                                    _dot(const Color(0xFFBFA8FF)),
                                  ],
                                ),

                                const SizedBox(width: 12),

                                // text column (pickup/delivery)
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Pickup',
                                        style: GoogleFonts.poppins(
                                          fontSize: 12,
                                          color: Colors.grey[600],
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        pickupLocation,
                                        style: GoogleFonts.poppins(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      const SizedBox(height: 12),
                                      Text(
                                        'Deliver To',
                                        style: GoogleFonts.poppins(
                                          fontSize: 12,
                                          color: Colors.grey[600],
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        deliverTo,
                                        style: GoogleFonts.poppins(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                // illustration on right
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: Image.asset(
                                    boxAsset,
                                    width: 110,
                                    height: 100,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),

                    // big Live Tracking button
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 18),
                        child: SizedBox(
                          height: 68,
                          child: Row(
                            children: [
                              // left small circle icon
                              Container(
                                width: 64,
                                height: 64,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(36),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.06),
                                      blurRadius: 12,
                                      offset: const Offset(0, 6),
                                    ),
                                  ],
                                ),
                                child: const Center(
                                  child: Icon(Icons.local_shipping_outlined),
                                ),
                              ),
                              const SizedBox(width: 14),
                              // main pill
                              Expanded(
                                child: Container(
                                  height: 64,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFDCC9FF),
                                    borderRadius: BorderRadius.circular(36),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        'Live Tracking',
                                        style: GoogleFonts.poppins(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      const Icon(
                                        Icons.arrow_forward_ios,
                                        size: 16,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _dot(Color color) {
    return Container(
      width: 12,
      height: 12,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

// simple decorative painter for route lines & nodes in the map area
class _RoutePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..strokeWidth = 4.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    // draw three-segment colorful path
    final p = Path();
    p.moveTo(size.width * 0.1, size.height * 0.85);
    p.quadraticBezierTo(
      size.width * 0.25,
      size.height * 0.6,
      size.width * 0.4,
      size.height * 0.65,
    );
    p.quadraticBezierTo(
      size.width * 0.55,
      size.height * 0.7,
      size.width * 0.7,
      size.height * 0.5,
    );
    p.quadraticBezierTo(
      size.width * 0.82,
      size.height * 0.35,
      size.width * 0.9,
      size.height * 0.4,
    );

    // multi-colored strokes drawn sequentially with slight offset effect
    final pPaint1 = paint..color = const Color(0xFF8EE2A7);
    canvas.drawPath(p, pPaint1);

    final pPaint2 = paint..color = const Color(0xFFBFA8FF);
    canvas.drawPath(p.shift(const Offset(0, -2)), pPaint2);

    // nodes
    final nodePaint = Paint()..style = PaintingStyle.fill;
    nodePaint.color = const Color(0xFF8EE2A7);
    canvas.drawCircle(
      Offset(size.width * 0.1, size.height * 0.85),
      10,
      nodePaint,
    );

    nodePaint.color = const Color(0xFFBFA8FF);
    canvas.drawCircle(
      Offset(size.width * 0.4, size.height * 0.65),
      12,
      nodePaint,
    );

    nodePaint.color = Colors.white;
    canvas.drawCircle(
      Offset(size.width * 0.7, size.height * 0.5),
      14,
      nodePaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
