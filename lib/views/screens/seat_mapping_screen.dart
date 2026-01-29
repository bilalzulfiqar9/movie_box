import 'package:flutter/material.dart';
import 'package:movie_box/gen/colors.gen.dart';

class SeatMappingScreen extends StatefulWidget {
  final String movieTitle;

  const SeatMappingScreen({super.key, required this.movieTitle});

  @override
  State<SeatMappingScreen> createState() => _SeatMappingScreenState();
}

class _SeatMappingScreenState extends State<SeatMappingScreen> {
  final int rows = 8;
  final int cols = 9;
  final Set<String> selectedSeats = {};

   final Set<String> takenSeats = {'3-4', '3-5', '5-2', '5-3'};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorName.white,
      appBar: AppBar(
        backgroundColor: ColorName.white,
        elevation: 0,
        leading: const BackButton(color: ColorName.black),
        centerTitle: true,
        title: Column(
          children: [
            Text(
              widget.movieTitle,
              style: const TextStyle(
                color: ColorName.black,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Text(
              'March 5, 2021 | 12:30 Hall 1',
              style: TextStyle(color: ColorName.blue, fontSize: 12),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
           CustomPaint(size: const Size(300, 40), painter: ScreenPainter()),
          const SizedBox(height: 50),
           Expanded(
            child: InteractiveViewer(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: List.generate(rows, (rowIndex) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(cols, (colIndex) {
                          final seatId = '$rowIndex-$colIndex';
                           if (colIndex == 2 || colIndex == 6) {
                            return Row(
                              children: [
                                _buildSeat(seatId),
                                const SizedBox(width: 20),
                              ],
                            );
                          }
                          return _buildSeat(seatId);
                        }),
                      ),
                    );
                  }),
                ),
              ),
            ),
          ),
          // Legend
          const Padding(
            padding: EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _LegendItem(color: ColorName.gold, label: 'Selected'),
                _LegendItem(color: ColorName.lightGrey, label: 'Not available'),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _LegendItem(color: ColorName.purple, label: 'VIP (150\$)'),
                _LegendItem(color: ColorName.blue, label: 'Regular (50\$)'),
              ],
            ),
          ),
          const Divider(),
           Container(
            padding: const EdgeInsets.all(20),
            color: ColorName.white,
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: ColorName.backgroundLight,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'Total Price',
                        style: TextStyle(color: ColorName.grey, fontSize: 12),
                      ),
                      Text(
                        '\$ ${selectedSeats.length * 50}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ), 
                    ],
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ColorName.blue,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () {
                     },
                    child: const Text(
                      'Proceed to pay',
                      style: TextStyle(
                        color: ColorName.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSeat(String seatId) {
    bool isSelected = selectedSeats.contains(seatId);
    bool isTaken = takenSeats.contains(seatId);
    bool isVIP =
        seatId.startsWith('7') || seatId.startsWith('8');  

    Color color;
    if (isTaken) {
      color = ColorName.lightGrey;
    } else if (isSelected) {
      color = ColorName.gold;
    } else if (isVIP) {
      color = ColorName.purple;
    } else {
      color = ColorName.blue;
    }

    return GestureDetector(
      onTap: isTaken
          ? null
          : () {
              setState(() {
                if (isSelected) {
                  selectedSeats.remove(seatId);
                } else {
                  selectedSeats.add(seatId);
                }
              });
            },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        height: 20,
        width: 20,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(4),
        ),
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendItem({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(width: 8),
        Text(label, style: const TextStyle(color: ColorName.grey)),
      ],
    );
  }
}

class ScreenPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = ColorName.blue.withAlpha((0.3 * 255).round())
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final path = Path();
    path.moveTo(0, size.height);
    path.quadraticBezierTo(size.width / 2, 0, size.width, size.height);

    canvas.drawPath(path, paint);

   }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
