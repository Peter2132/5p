import 'package:flutter/material.dart';

void main() => runApp(const MeditateApp());

class MeditateApp extends StatelessWidget {
  const MeditateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FigmaScreen(),
    );
  }
}

class StatusBar extends StatelessWidget {
  const StatusBar({super.key});

  @override
  Widget build(BuildContext context) {
    const barColor = Color(0xFF09101D);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          '9:41',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: barColor,
          ),
        ),
        Row(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(4, (i) {
                return Container(
                  width: 3,
                  height: 4.0 + i * 3,
                  margin: const EdgeInsets.symmetric(horizontal: 1),
                  decoration: BoxDecoration(
                    color: barColor,
                    borderRadius: BorderRadius.circular(1),
                  ),
                );
              }),
            ),
            const SizedBox(width: 6),
            const Icon(Icons.wifi, size: 18, color: barColor),
            const SizedBox(width: 6),
            Container(
              width: 24,
              height: 11,
              decoration: BoxDecoration(
                border: Border.all(color: barColor, width: 1),
                borderRadius: BorderRadius.circular(3),
              ),
              child: Container(
                margin: const EdgeInsets.all(1),
                decoration: BoxDecoration(
                  color: barColor,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            Container(
              width: 2,
              height: 5,
              margin: const EdgeInsets.only(left: 1),
              decoration: BoxDecoration(
                color: barColor,
                borderRadius: BorderRadius.circular(1),
              ),
            ),
          ],
        ),
      ],
    );
  }
}


class TriangleWithCutoutIcon extends StatelessWidget {
  final Color color;
  final double size;

  const TriangleWithCutoutIcon({
    super.key,
    required this.color,
    this.size = 42,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Stack(
        children: [
          Center(
            child: Padding(
              padding: EdgeInsets.only(left: size * 0.15), 
              child: CustomPaint(
                size: Size(size * 0.4, size * 0.4), 
                painter: TrianglePainter(color: Colors.white),
              ),
            ),
          ),
          Center(
            child: Padding(
              padding: EdgeInsets.only(left: size * 0.1),
              child: CustomPaint(
                size: Size(size * 0.25, size * 0.25), 
                painter: TrianglePainter(color: color),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class TrianglePainter extends CustomPainter {
  final Color color;

  TrianglePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(0, 0);
    path.lineTo(size.width, size.height / 2);
    path.lineTo(0, size.height);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class FigmaScreen extends StatelessWidget {
  const FigmaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            const Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: StatusBar(),
              ),
            ),
            Positioned(
              left: 9,
              top: 53,
              width: 360,
              height: 231,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.asset(
                  'assets/main.png',
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const Positioned(
              left: 24,
              top: 297,
              right: 26,
              height: 24,
              child: Text(
                'Peter March',
                style: TextStyle(
                  fontFamily: 'Plus Jakarta Sans',
                  fontWeight: FontWeight.w500,
                  fontSize: 12,
                  height: 22 / 12,
                  color: Colors.black54,
                ),
              ),
            ),
            Positioned(
              left: 26,
              top: 322,
              width: 336,
              height: 102,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Mind Deep Relax',
                    style: TextStyle(
                      fontFamily: 'Plus Jakarta Sans',
                      fontWeight: FontWeight.w700,
                      fontSize: 20,
                      height: 22 / 20,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Join the Community as we prepare over 33 days to relax and feel joy with the mind and happiness session across the World.',
                    style: TextStyle(
                      fontFamily: 'Plus Jakarta Sans',
                      fontWeight: FontWeight.w400,
                      fontSize: 15,
                      height: 22 / 15,
                      color: Color(0xFF1E1E1E),
                    ),
                  ),
                ],
              ),
            ),
           Positioned(
              left: 24,
              top: 448,
              width: 342,
              height: 50,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF039EA2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(100),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 20,
                      height: 20,
                      child: Stack(
                        children: [
                          Center(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 3), 
                              child: CustomPaint(
                                size: const Size(15, 15), 
                                painter: TrianglePainter(color: Colors.white),
                              ),
                            ),
                          ),
                          Center(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 1.5), 
                              child: CustomPaint(
                                size: const Size(10, 10),
                                painter: TrianglePainter(color: Color(0xFF039EA2)),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'Play Next Session',
                      style: TextStyle(
                        fontFamily: 'Plus Jakarta Sans',
                        fontWeight: FontWeight.w500,
                        fontSize: 17,
                        height: 22 / 17,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            ..._buildTableViewCells(),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildTableViewCells() {
    const double left = 7;
    final List<double> tops = [522, 595, 668];
    final List<Color> colors = [Color(0xFF2F80ED), Color(0xFF039EA2), Color(0xFFF09235)];
    final List<String> titles = ['Sweet Memorisee', 'A Day Dream', 'Mind Explore'];
    final List<String> descriptions = [
      'December 29 Pre-Launch',
      'December 29 Pre-Launch',
      'December 29 Pre-Launch',
    ];

    return List.generate(3, (index) {
      return Positioned(
        left: left,
        top: tops[index],
        width: 358,
        height: 73,
        child: Column(
          children: [
            Expanded(
              child: Container(
                color: Colors.white,
                child: Row(
                  children: [
                    const SizedBox(width: 13),
                    TriangleWithCutoutIcon(
                      color: colors[index],
                      size: 42,
                    ),
                    const SizedBox(width: 13),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          titles[index],
                          style: const TextStyle(
                            fontFamily: 'Plus Jakarta Sans',
                            fontWeight: FontWeight.w700,
                            fontSize: 17,
                            height: 22 / 17,
                            color: Color(0xFF1E1E1E),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          descriptions[index],
                          style: const TextStyle(
                            fontFamily: 'Plus Jakarta Sans',
                            fontWeight: FontWeight.w400,
                            fontSize: 12,
                            height: 20 / 12,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    const Icon(Icons.more_horiz, color: Colors.grey),
                    const SizedBox(width: 10),
                  ],
                ),
              ),
            ),
            const Divider(height: 1, color: Colors.grey),
          ],
        ),
      );
    });
  }
}