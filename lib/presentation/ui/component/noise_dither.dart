import 'dart:async';
import 'dart:math';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

class NoiseDither extends StatefulWidget {
  const NoiseDither({required this.child, this.amplitude = 3, super.key});

  final Widget child;
  final int amplitude;

  @override
  State<NoiseDither> createState() => _NoiseDitherState();
}

class _NoiseDitherState extends State<NoiseDither> {
  static const int _tileSize = 128;
  static final Map<int, Future<List<ui.Image>>> _cache = {};

  List<ui.Image>? _tiles;

  @override
  void initState() {
    super.initState();
    _cache
        .putIfAbsent(
          widget.amplitude,
          () => Future.wait([_noiseTile(1), _noiseTile(2)]),
        )
        .then((tiles) {
          if (mounted) setState(() => _tiles = tiles);
        });
  }

  Future<ui.Image> _noiseTile(int seed) {
    final Random random = Random(seed);
    final Uint8List pixels = Uint8List(_tileSize * _tileSize * 4);
    for (int i = 0; i < pixels.length; i += 4) {
      final int value = random.nextInt(widget.amplitude + 1);
      pixels[i] = value;
      pixels[i + 1] = value;
      pixels[i + 2] = value;
      pixels[i + 3] = 255;
    }
    final Completer<ui.Image> completer = Completer<ui.Image>();
    ui.decodeImageFromPixels(
      pixels,
      _tileSize,
      _tileSize,
      ui.PixelFormat.rgba8888,
      completer.complete,
    );
    return completer.future;
  }

  @override
  Widget build(BuildContext context) {
    final List<ui.Image>? tiles = _tiles;

    return Stack(
      children: [
        widget.child,
        if (tiles != null)
          Positioned.fill(
            child: IgnorePointer(
              child: CustomPaint(
                painter: _NoisePainter(
                  plus: tiles[0],
                  minus: tiles[1],
                  pixelRatio: MediaQuery.devicePixelRatioOf(context),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _NoisePainter extends CustomPainter {
  const _NoisePainter({
    required this.plus,
    required this.minus,
    required this.pixelRatio,
  });

  final ui.Image plus;
  final ui.Image minus;
  final double pixelRatio;

  @override
  void paint(Canvas canvas, Size size) {
    final Rect rect = Offset.zero & size;
    final Float64List matrix = Matrix4.diagonal3Values(
      1 / pixelRatio,
      1 / pixelRatio,
      1,
    ).storage;

    canvas.drawRect(
      rect,
      Paint()
        ..blendMode = BlendMode.plus
        ..shader = ImageShader(
          plus,
          TileMode.repeated,
          TileMode.repeated,
          matrix,
        ),
    );
    canvas.drawRect(
      rect,
      Paint()
        ..blendMode = BlendMode.difference
        ..shader = ImageShader(
          minus,
          TileMode.repeated,
          TileMode.repeated,
          matrix,
        ),
    );
  }

  @override
  bool shouldRepaint(covariant _NoisePainter oldDelegate) {
    return oldDelegate.plus != plus ||
        oldDelegate.minus != minus ||
        oldDelegate.pixelRatio != pixelRatio;
  }
}
