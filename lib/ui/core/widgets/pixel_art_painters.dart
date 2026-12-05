import 'package:flutter/material.dart';
import 'package:pixel_study/domain/models/deck.dart';
import 'package:pixel_study/ui/core/theme/pixel_theme.dart';

/// Renders a crisp pixel-art sprite from an ASCII character grid.
class PixelSprite extends StatelessWidget {
  const PixelSprite({
    super.key,
    required this.rows,
    required this.palette,
    this.size = 48,
  });

  final List<String> rows;
  final Map<String, Color> palette;
  final double size;

  @override
  Widget build(BuildContext context) {
    final rowCount = rows.length;
    final colCount = rows.isEmpty ? 1 : rows.first.length;
    final aspect = colCount / (rowCount == 0 ? 1 : rowCount);

    return SizedBox(
      width: size * aspect,
      height: size,
      child: CustomPaint(
        painter: _PixelGridPainter(rows: rows, palette: palette),
      ),
    );
  }
}

class _PixelGridPainter extends CustomPainter {
  const _PixelGridPainter({required this.rows, required this.palette});

  final List<String> rows;
  final Map<String, Color> palette;

  @override
  void paint(Canvas canvas, Size size) {
    if (rows.isEmpty) return;
    final rowCount = rows.length;
    final colCount = rows.first.length;
    final pxW = size.width / colCount;
    final pxH = size.height / rowCount;
    final paint = Paint()..isAntiAlias = false;

    for (var r = 0; r < rowCount; r++) {
      final line = rows[r];
      for (var c = 0; c < line.length; c++) {
        final ch = line[c];
        if (ch == '.' || ch == ' ') continue;
        final color = palette[ch];
        if (color == null) continue;
        paint.color = color;
        // Slight 0.35px overlap prevents hairline seams at fractional DPI scales.
        canvas.drawRect(
          Rect.fromLTWH(c * pxW, r * pxH, pxW + 0.35, pxH + 0.35),
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _PixelGridPainter oldDelegate) =>
      oldDelegate.rows != rows || oldDelegate.palette != palette;
}

/// Chunky pixel-art "PIXEL STUDY" title with 3D drop shadow and twinkling stars.
class PixelStudyWordmark extends StatelessWidget {
  const PixelStudyWordmark({super.key, this.scale = 1.0});

  final double scale;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 280 * scale,
      height: 112 * scale,
      child: CustomPaint(
        painter: _PixelWordmarkPainter(),
      ),
    );
  }
}

class _PixelWordmarkPainter extends CustomPainter {
  static const Map<String, List<String>> _glyphs = {
    'P': [
      '1111.',
      '1...1',
      '1...1',
      '1111.',
      '1....',
      '1....',
      '1....',
    ],
    'I': [
      '111',
      '.1.',
      '.1.',
      '.1.',
      '.1.',
      '.1.',
      '111',
    ],
    'X': [
      '1...1',
      '1...1',
      '.1.1.',
      '..1..',
      '.1.1.',
      '1...1',
      '1...1',
    ],
    'E': [
      '11111',
      '1....',
      '1....',
      '1111.',
      '1....',
      '1....',
      '11111',
    ],
    'L': [
      '1....',
      '1....',
      '1....',
      '1....',
      '1....',
      '1....',
      '11111',
    ],
    'S': [
      '.1111',
      '1....',
      '1....',
      '.111.',
      '....1',
      '....1',
      '1111.',
    ],
    'T': [
      '11111',
      '..1..',
      '..1..',
      '..1..',
      '..1..',
      '..1..',
      '..1..',
    ],
    'U': [
      '1...1',
      '1...1',
      '1...1',
      '1...1',
      '1...1',
      '1...1',
      '.111.',
    ],
    'D': [
      '1111.',
      '1...1',
      '1...1',
      '1...1',
      '1...1',
      '1...1',
      '1111.',
    ],
    'Y': [
      '1...1',
      '1...1',
      '.1.1.',
      '..1..',
      '..1..',
      '..1..',
      '..1..',
    ],
  };

  @override
  void paint(Canvas canvas, Size size) {
    final px = size.width / 50;
    final paint = Paint()..isAntiAlias = false;

    void drawWord(String word, double startY) {
      var totalCols = 0;
      for (var i = 0; i < word.length; i++) {
        totalCols += _glyphs[word[i]]!.first.length;
        if (i < word.length - 1) totalCols += 2;
      }
      var cursorX = (size.width - totalCols * px) / 2;

      for (var i = 0; i < word.length; i++) {
        final matrix = _glyphs[word[i]]!;
        final cols = matrix.first.length;

        // 1. Pixel outline / shadow layer
        paint.color = const Color(0xFF564491);
        for (var r = 0; r < matrix.length; r++) {
          for (var c = 0; c < cols; c++) {
            if (matrix[r][c] != '1') continue;
            final x = cursorX + c * px;
            final y = startY + r * px;
            canvas.drawRect(
              Rect.fromLTWH(x + px * 0.65, y + px * 0.75, px + 0.4, px + 0.4),
              paint,
            );
          }
        }

        // 2. Main lavender body with subtle vertical gradient feel
        for (var r = 0; r < matrix.length; r++) {
          paint.color = r < 2
              ? const Color(0xFFABA0EE)
              : (r < 5 ? const Color(0xFF8F7FE0) : const Color(0xFF7B69CC));
          for (var c = 0; c < cols; c++) {
            if (matrix[r][c] != '1') continue;
            final x = cursorX + c * px;
            final y = startY + r * px;
            canvas.drawRect(
              Rect.fromLTWH(x, y, px + 0.4, px + 0.4),
              paint,
            );
          }
        }

        // 3. Crisp top highlight pixel
        paint.color = const Color(0xFFE6E0FF);
        for (var c = 0; c < cols; c++) {
          if (matrix[0][c] == '1') {
            canvas.drawRect(
              Rect.fromLTWH(cursorX + c * px, startY, px * 0.6, px * 0.35),
              paint,
            );
          }
        }

        cursorX += (cols + 2) * px;
      }
    }

    drawWord('PIXEL', px * 1.5);
    drawWord('STUDY', px * 11.2);

    // Decorative yellow pixel stars flanking the title
    _drawStar(canvas, Offset(px * 4, px * 3.5), px * 0.85, const Color(0xFFFFDE6B));
    _drawStar(canvas, Offset(size.width - px * 4.5, px * 12), px * 0.9, const Color(0xFFFFDE6B));
    _drawMiniSparkle(canvas, Offset(size.width - px * 6.5, px * 2.5), px * 0.7, Colors.white);
    _drawMiniSparkle(canvas, Offset(px * 6.5, px * 15.5), px * 0.65, Colors.white);
  }

  void _drawStar(Canvas canvas, Offset center, double unit, Color color) {
    final p = Paint()
      ..color = color
      ..isAntiAlias = false;
    final rects = [
      Rect.fromLTWH(center.dx - unit * 0.5, center.dy - unit * 2, unit, unit * 4),
      Rect.fromLTWH(center.dx - unit * 2, center.dy - unit * 0.5, unit * 4, unit),
      Rect.fromLTWH(center.dx - unit, center.dy - unit, unit * 2, unit * 2),
    ];
    for (final r in rects) {
      canvas.drawRect(r, p);
    }
  }

  void _drawMiniSparkle(Canvas canvas, Offset center, double unit, Color color) {
    final p = Paint()
      ..color = color.withValues(alpha: 0.9)
      ..isAntiAlias = false;
    canvas.drawRect(Rect.fromLTWH(center.dx - unit * 0.5, center.dy - unit * 1.5, unit, unit * 3), p);
    canvas.drawRect(Rect.fromLTWH(center.dx - unit * 1.5, center.dy - unit * 0.5, unit * 3, unit), p);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Scenic pastel pixel-art backdrop for the Landing Page (sky, sakura tree, grass).
class LandingBackdropPainter extends CustomPainter {
  const LandingBackdropPainter({this.petalPhase = 0.0});

  final double petalPhase;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // 1. Sky Gradient
    final skyPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          PixelColors.skyTop,
          PixelColors.skyMid,
          PixelColors.skyBottom,
          Color(0xFFFDF0E8),
        ],
        stops: [0.0, 0.36, 0.72, 1.0],
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawRect(Rect.fromLTWH(0, 0, w, h), skyPaint);

    final unit = (w / 72).clamp(4.0, 9.0);
    final p = Paint()..isAntiAlias = false;

    // 2. Soft pixel clouds
    _drawPixelCloud(canvas, Offset(w * 0.12, h * 0.12), unit * 0.9, p);
    _drawPixelCloud(canvas, Offset(w * 0.74, h * 0.18), unit * 1.1, p);
    _drawPixelCloud(canvas, Offset(w * 0.55, h * 0.42), unit * 0.8, p);

    // 3. Twinkling sky stars
    final stars = [
      Offset(w * 0.14, h * 0.07),
      Offset(w * 0.85, h * 0.08),
      Offset(w * 0.25, h * 0.26),
      Offset(w * 0.88, h * 0.29),
      Offset(w * 0.78, h * 0.46),
    ];
    for (final s in stars) {
      p.color = Colors.white.withValues(alpha: 0.75);
      canvas.drawRect(Rect.fromLTWH(s.dx, s.dy - unit * 0.6, unit * 0.5, unit * 1.7), p);
      canvas.drawRect(Rect.fromLTWH(s.dx - unit * 0.6, s.dy, unit * 1.7, unit * 0.5), p);
    }

    // 4. Distant soft lavender hill
    final hillY = h * 0.66;
    p.color = const Color(0xFFD5DDF0).withValues(alpha: 0.6);
    canvas.drawOval(
      Rect.fromLTWH(-w * 0.15, hillY - unit * 5, w * 0.85, unit * 14),
      p,
    );
    p.color = const Color(0xFFA7C9A2);
    canvas.drawOval(
      Rect.fromLTWH(w * 0.25, hillY - unit * 2, w * 0.95, unit * 16),
      p,
    );

    // 5. Pixel Sakura (Cherry Blossom) tree on the left side
    final meadowTop = h * 0.70;
    _drawSakuraTree(canvas, Offset(w * 0.03, meadowTop + unit * 3), unit, p);

    // 6. Cute pink pixel butterfly fluttering mid-right
    final bOffset = Offset(w * 0.70, h * 0.50 + (petalPhase - 0.5) * unit * 1.5);
    _drawButterfly(canvas, bOffset, unit * 0.75, p);

    // 7. Floating sakura petals
    final petalOffsets = [
      Offset(w * 0.30, h * 0.48),
      Offset(w * 0.44, h * 0.55),
      Offset(w * 0.62, h * 0.40),
      Offset(w * 0.22, h * 0.60),
      Offset(w * 0.82, h * 0.58),
    ];
    for (var i = 0; i < petalOffsets.length; i++) {
      final pos = petalOffsets[i];
      final driftY = ((petalPhase + i * 0.2) % 1.0) * unit * 4;
      p.color = i.isEven ? const Color(0xFFF6A6C4) : const Color(0xFFFCD6E6);
      canvas.drawRect(
        Rect.fromLTWH(pos.dx, pos.dy + driftY, unit * 0.8, unit * 0.55),
        p,
      );
    }

    // 8. Stepped Pixel Meadow at bottom
    p.color = PixelColors.grassLight;
    canvas.drawRect(Rect.fromLTWH(0, meadowTop, w, h - meadowTop), p);

    // Pixel grass ridge steps
    p.color = PixelColors.grassMid;
    canvas.drawRect(Rect.fromLTWH(0, meadowTop + unit * 3, w, h - meadowTop), p);
    p.color = PixelColors.grassDark;
    canvas.drawRect(Rect.fromLTWH(0, h * 0.86, w, h * 0.14), p);

    // Tiny pixel grass blades & daisies
    final flowers = [
      Offset(w * 0.16, meadowTop + unit * 2.2),
      Offset(w * 0.34, meadowTop + unit * 3.8),
      Offset(w * 0.76, meadowTop + unit * 2.5),
      Offset(w * 0.88, meadowTop + unit * 4.5),
      Offset(w * 0.24, meadowTop + unit * 6.0),
    ];
    for (var i = 0; i < flowers.length; i++) {
      final f = flowers[i];
      p.color = const Color(0xFF4F8254);
      canvas.drawRect(Rect.fromLTWH(f.dx, f.dy + unit * 0.6, unit * 0.5, unit * 0.8), p);
      p.color = i.isEven ? Colors.white : const Color(0xFFFFD8E6);
      canvas.drawRect(Rect.fromLTWH(f.dx - unit * 0.3, f.dy, unit * 1.1, unit * 0.7), p);
      p.color = const Color(0xFFFFDC6C);
      canvas.drawRect(Rect.fromLTWH(f.dx, f.dy + unit * 0.15, unit * 0.45, unit * 0.4), p);
    }
  }

  void _drawPixelCloud(Canvas canvas, Offset origin, double u, Paint p) {
    p.color = Colors.white.withValues(alpha: 0.78);
    canvas.drawRect(Rect.fromLTWH(origin.dx + u * 2, origin.dy, u * 5, u * 1.5), p);
    canvas.drawRect(Rect.fromLTWH(origin.dx, origin.dy + u * 1.2, u * 9, u * 2), p);
    canvas.drawRect(Rect.fromLTWH(origin.dx + u * 1, origin.dy + u * 2.8, u * 7, u * 1), p);
  }

  void _drawSakuraTree(Canvas canvas, Offset base, double u, Paint p) {
    // Trunk
    p.color = const Color(0xFF7B574B);
    canvas.drawRect(Rect.fromLTWH(base.dx + u * 3.5, base.dy - u * 15, u * 3.2, u * 16), p);
    p.color = const Color(0xFF5D3F36);
    canvas.drawRect(Rect.fromLTWH(base.dx + u * 5.6, base.dy - u * 14, u * 1.2, u * 15), p);

    // Branches
    p.color = const Color(0xFF7B574B);
    canvas.drawRect(Rect.fromLTWH(base.dx + u * 5.5, base.dy - u * 14, u * 5.5, u * 1.6), p);
    canvas.drawRect(Rect.fromLTWH(base.dx + u * 1.0, base.dy - u * 12, u * 3.5, u * 1.5), p);

    // Blossom clusters (layered pastel pinks)
    final clusters = [
      (Offset(base.dx - u * 2, base.dy - u * 24), Size(u * 13, u * 7), const Color(0xFFF39AC0)),
      (Offset(base.dx + u * 5, base.dy - u * 22), Size(u * 12, u * 6.5), const Color(0xFFF7B4D1)),
      (Offset(base.dx - u * 3, base.dy - u * 19), Size(u * 11, u * 5.5), const Color(0xFFF9CBE0)),
      (Offset(base.dx + u * 3, base.dy - u * 26), Size(u * 9, u * 4.5), const Color(0xFFFDE2EE)),
      (Offset(base.dx + u * 8, base.dy - u * 17), Size(u * 7.5, u * 4.5), const Color(0xFFF5A2C6)),
    ];
    for (final c in clusters) {
      p.color = c.$3;
      canvas.drawRect(Rect.fromLTWH(c.$1.dx, c.$1.dy, c.$2.width, c.$2.height), p);
    }
  }

  void _drawButterfly(Canvas canvas, Offset pos, double u, Paint p) {
    p.color = const Color(0xFFF58FB5);
    canvas.drawRect(Rect.fromLTWH(pos.dx - u * 1.6, pos.dy - u * 1.2, u * 1.4, u * 1.8), p);
    canvas.drawRect(Rect.fromLTWH(pos.dx + u * 0.5, pos.dy - u * 1.2, u * 1.4, u * 1.8), p);
    p.color = const Color(0xFF4D3866);
    canvas.drawRect(Rect.fromLTWH(pos.dx - u * 0.2, pos.dy - u * 0.8, u * 0.6, u * 1.8), p);
  }

  @override
  bool shouldRepaint(covariant LandingBackdropPainter oldDelegate) =>
      oldDelegate.petalPhase != petalPhase;
}

/// Pose options for the PixelStudy cat mascot.
enum PixelCatPose {
  reading,
  backpack,
}

/// Adorable pixel-art white cat mascot matching the reference design.
class PixelCatMascot extends StatelessWidget {
  const PixelCatMascot({
    super.key,
    required this.pose,
    this.size = 96,
  });

  final PixelCatPose pose;
  final double size;

  static const Map<String, Color> _palette = {
    'O': Color(0xFF3E2B50), // dark plum outline
    'W': Color(0xFFFFFBFE), // crisp white fur
    'S': Color(0xFFEDE2F2), // soft lavender shading
    'P': Color(0xFFF6A5C0), // pink inner ear & cheeks
    'E': Color(0xFF3A274A), // eyes / mouth
    'B': Color(0xFF9C84DC), // lavender book cover
    'L': Color(0xFFF4ECFF), // open book pages
    'D': Color(0xFF6B53AE), // dark book spine
    'K': Color(0xFFB77B54), // brown backpack
    'M': Color(0xFF8C5636), // backpack strap / shadow
    'G': Color(0xFFF0BC84), // tan/peach book
  };

  static const List<String> _readingRows = [
    '..OO..........OO......',
    '.OWWO........OWWO.....',
    '.OWPWO......OWPWO.....',
    '.OWPWOOOOOOOOOWPWO....',
    '.OWWWWWWWWWWWWWWWWO...',
    'OWWWWWWWWWWWWWWWWWWO..',
    'OWWEEWWWWWWWWWWEEWWO..',
    'OWWPPWWWWEEWWWWPPWWO..',
    'OWWWWWWWWWWWWWWWWWWO..',
    '.OWWWWWWWWWWWWWWWWO...',
    '..OOWWWWWWWWWWWWOO....',
    '..OWWWDDDDDDDDWWWO....',
    '.OWWWDBBBBBBBBDWWWO...',
    '.OWWWDBLLLLLLBDWWWO...',
    '.OWWOOLLLLLLLLOOOWO...',
    '..OWWDBLLLLLLBDWWO....',
    '..OWWDBBBBBBBBDWWO..OO',
    '..OWSSDDDDDDDDSSWO.OWO',
    '..OWSSSSSSSSSSSSWOOOWO',
    '...OOWWSSSSSSWWOOOOOO.',
    '....OOOO....OOOO......',
  ];

  static const List<String> _backpackRows = [
    '..OO..........OO......',
    '.OWWO........OWWO.....',
    '.OWPWO......OWPWO.....',
    '.OWPWOOOOOOOOOWPWO....',
    '.OWWWWWWWWWWWWWWWWO...',
    'OWWWWWWWWWWWWWWWWWWO..',
    'OWWEEWWWWWWWWWWEEWWO..',
    'OWWPPWWWWEEWWWWPPWWO..',
    'OWWWWWWWWWWWWWWWWWWO..',
    '.OWWWWWWWWWWWWWWWWO...',
    '..OOWWWWWWWWWWWWOO....',
    '.OWWWWWWWWWWWWWWOO....',
    'OWWWWWWWWWWWWWWWKKO...',
    'OWGGGGWWWMWWWWWWKKMO..',
    'OGLLLLGWWMWWWWWWKKMO..',
    'OGLLLLGWWWWWWWWWKKMO..',
    'OWGGGGWWSSWWWWWWMMO.OO',
    '.OWWWWSSSSSSWWWWOO.OWO',
    '..OWSSSSSSSSSSSWOOOOWO',
    '...OOWWSSSSSSWWOOOOOO.',
    '....OOOO....OOOO......',
  ];

  @override
  Widget build(BuildContext context) {
    return PixelSprite(
      rows: pose == PixelCatPose.reading ? _readingRows : _backpackRows,
      palette: _palette,
      size: size,
    );
  }
}

/// Circular pixel-art learner avatar shown at top-left of the Dashboard.
class PixelLearnerAvatar extends StatelessWidget {
  const PixelLearnerAvatar({super.key, this.size = 44});

  final double size;

  static const Map<String, Color> _palette = {
    'O': Color(0xFF3E2B56),
    'H': Color(0xFF47376E), // dark indigo hair
    'h': Color(0xFF635094), // hair highlight
    'F': Color(0xFFFCDFD0), // skin
    'C': Color(0xFFF6A2B8), // cheeks
    'E': Color(0xFF332556), // eyes
    'S': Color(0xFF8F76D9), // lavender top
  };

  static const List<String> _rows = [
    '....OOOOOO....',
    '..OOHHHHHHOO..',
    '.OHHHhhhHHHHO.',
    '.OHHHHHHHHHHO.',
    'OHHHFFFFFFHHHO',
    'OHHFFFFFFFFHHO',
    'OHFEFFFFFFEFHO',
    'OHFCFFFFFFCFHO',
    '.OHFFFFFFFFHO.',
    '.OOHFFFFFFHOO.',
    '..OOSSSSSSOO..',
    '.OSSSSSSSSSSO.',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: PixelColors.surfaceLavender,
        border: Border.all(color: PixelColors.lavenderBorder, width: 2),
        boxShadow: const [
          BoxShadow(
            color: PixelColors.cardShadow,
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Center(
        child: PixelSprite(
          rows: _rows,
          palette: _palette,
          size: size * 0.68,
        ),
      ),
    );
  }
}

/// Pixel flame icon for the daily study streak badge.
class PixelFlameIcon extends StatelessWidget {
  const PixelFlameIcon({super.key, this.size = 18});

  final double size;

  static const Map<String, Color> _palette = {
    'O': Color(0xFFD96426),
    'M': Color(0xFFF48C2E),
    'Y': Color(0xFFFFD85A),
  };

  static const List<String> _rows = [
    '....O.....',
    '...OO.....',
    '..OMOO....',
    '.OMMMOO...',
    'OOMYMMOO..',
    'OMYYYMMO..',
    'OMYYYMMO..',
    'OMYYYYMO..',
    '.OMYYMO...',
    '..OOOO....',
  ];

  @override
  Widget build(BuildContext context) {
    return PixelSprite(rows: _rows, palette: _palette, size: size);
  }
}

/// Cozy pixel-art icon tile used inside each Deck card.
class PixelDeckIcon extends StatelessWidget {
  const PixelDeckIcon({
    super.key,
    required this.iconType,
    this.size = 48,
  });

  final DeckIconType iconType;
  final double size;

  static const Map<String, Color> _palette = {
    'O': Color(0xFF423266),
    'B': Color(0xFF6B84BA),
    'b': Color(0xFF9AB4E3),
    'W': Color(0xFFFFFFFF),
    'C': Color(0xFF79B4EC),
    'c': Color(0xFFB7DCFA),
    'G': Color(0xFFA7B6CF),
    'Y': Color(0xFFF5C953),
    'y': Color(0xFFFFE58F),
    'P': Color(0xFF8C72D1),
    'p': Color(0xFFCBBBF4),
  };

  static const List<String> _bookRows = [
    '..OOOOOOOOO..',
    '.OBBBBBBBBBO.',
    '.OBWWWWWWWBO.',
    '.OBbBBBBBbBO.',
    '.OBbWWWWBbBO.',
    '.OBbBBBBBbBO.',
    '.OBbWWWWBbBO.',
    '.OBbBBBBBbBO.',
    '.OBBBBBBBBBO.',
    '..OOOOOOOOO..',
  ];

  static const List<String> _cloudRows = [
    '....OOOO.....',
    '...OCCCCO....',
    '.OOCCCCCCOO..',
    'OCCCcWWcCCCO.',
    'OCCCCCCCCCCO.',
    'OCcCCCCCCcCO.',
    '.OOOOOOOOOO..',
  ];

  static const List<String> _calculatorRows = [
    '..OOOOOOOO..',
    '.OBBBBBBBBO.',
    '.OBcWWWWcBO.',
    '.OBBBBBBBBO.',
    '.OBGGBBGGBO.',
    '.OBGGBBGGBO.',
    '.OBGGBBYYBO.',
    '.OBBBBBBBBO.',
    '..OOOOOOOO..',
  ];

  static const List<String> _shieldRows = [
    '.OOOOOOOOOO.',
    'OPPPPPPPPPPO',
    'OPppWWWWppPO',
    'OPppWWWWppPO',
    'OPPPPPPPPPPO',
    '.OPPPPPPPPO.',
    '..OPPPPPPO..',
    '...OOPPOO...',
    '.....OO.....',
  ];

  static const List<String> _trophyRows = [
    '.OOOOOOOOOO.',
    'OYYyyyyyyYYO',
    'OYYyWWWWyYYO',
    '.OYYYYYYYYO.',
    '..OYYYYYYO..',
    '...OOYYOO...',
    '.....YY.....',
    '..OOYYYYOO..',
    '.OOOOOOOOOO.',
  ];

  List<String> get _rowsForType {
    switch (iconType) {
      case DeckIconType.book:
        return _bookRows;
      case DeckIconType.cloud:
        return _cloudRows;
      case DeckIconType.calculator:
        return _calculatorRows;
      case DeckIconType.shield:
        return _shieldRows;
      case DeckIconType.trophy:
        return _trophyRows;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: PixelColors.surfaceTinted,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: PixelColors.cardBorder, width: 1.5),
      ),
      child: Center(
        child: PixelSprite(
          rows: _rowsForType,
          palette: _palette,
          size: size * 0.54,
        ),
      ),
    );
  }
}
