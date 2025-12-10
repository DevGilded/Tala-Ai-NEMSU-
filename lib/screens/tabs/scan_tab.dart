import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

import '../../main.dart';

class ScanTab extends StatefulWidget {
  const ScanTab({super.key});

  @override
  State<ScanTab> createState() => _ScanTabState();
}

class _ScanTabState extends State<ScanTab> {
  late CameraController _controller;
  late Future<void> _initializeCamera;

  @override
  void initState() {
    super.initState();

    _controller = CameraController(
      cameras.first,
      ResolutionPreset.high,
      enableAudio: false,
    );

    _initializeCamera = _controller.initialize();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Color(0xFFF6F1E9),
      body: Column(
        children: [
          buildAppBar(),

          /// CAMERA + SCAN AREA
          Expanded(
            child: FutureBuilder(
              future: _initializeCamera,
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return const Center(child: CircularProgressIndicator());
                }

                return Stack(
                  alignment: Alignment.center,
                  children: [
                    /// CAMERA PREVIEW
                    Center(
                      child: SizedBox(
                        width: screenWidth,
                        height: screenWidth, // ✅ force 1:1
                        child: ClipRect(
                          child: OverflowBox(
                            alignment: Alignment.center,
                            child: FittedBox(
                              fit: BoxFit.cover,
                              child: SizedBox(
                                width: _controller.value.previewSize!.height,
                                height: _controller.value.previewSize!.width,
                                child: CameraPreview(_controller),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                    /// DARK OVERLAY
                    Positioned.fill(
                      child: CustomPaint(
                        painter: _ScannerOverlayPainter(scanSize: screenWidth),
                      ),
                    ),

                    /// SCAN BORDER
                    Container(
                      width: screenWidth,
                      height: screenWidth,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),

          const SizedBox(height: 20),

          /// CAPTURE BUTTON
          IconButton(
            icon: const Icon(Icons.camera_alt, size: 48, color: Colors.white),
            onPressed: () async {
              try {
                await _initializeCamera;
                final image = await _controller.takePicture();
                // debugPrint('Scanned image saved at: ${image.path}');
                if (!mounted) return;

                _showPreviewModal(context, image.path);
              } catch (e) {
                debugPrint('Capture error: $e');
              }
            },
          ),

          const SizedBox(height: 80),
        ],
      ),
    );
  }

  Container buildAppBar() => Container(
    color: const Color(0xFFF6F1E9),
    height: 100,
    alignment: Alignment.center,
    child: const Text(
      'SCAN',
      style: TextStyle(
        color: Color(0xFF4F200D),
        fontFamily: 'Copperplate_Gothic_Bold',
        fontWeight: FontWeight.bold,
        fontSize: 26,
        letterSpacing: 5,
      ),
    ),
  );
}

class _ScannerOverlayPainter extends CustomPainter {
  final double scanSize;

  _ScannerOverlayPainter({required this.scanSize});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Color(0xFFF6F1E9).withValues(alpha: 0.6);

    final rect = Rect.fromLTWH(
      0,
      (size.height - scanSize) / 2,
      scanSize,
      scanSize,
    );

    final fullPath = Path()
      ..addRect(Rect.fromLTWH(0, 0, size.width, size.height));
    final holePath = Path()..addRect(rect);

    final overlay = Path.combine(PathOperation.difference, fullPath, holePath);

    canvas.drawPath(overlay, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

void _showPreviewModal(BuildContext context, String imagePath) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.black,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) {
      return Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// PREVIEW TITLE
            const Text(
              'Scanned Image',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            /// IMAGE PREVIEW (1:1)
            AspectRatio(
              aspectRatio: 1,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.file(File(imagePath), fit: BoxFit.cover),
              ),
            ),

            const SizedBox(height: 20),

            /// ACTION BUTTONS
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.white),
                    ),
                    onPressed: () {
                      Navigator.pop(context); // Retake
                    },
                    child: const Text(
                      'Retake',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                      debugPrint('Confirmed image: $imagePath');
                      // ✅ send image forward / save / process OCR
                    },
                    child: const Text('Use Photo'),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),
          ],
        ),
      );
    },
  );
}
