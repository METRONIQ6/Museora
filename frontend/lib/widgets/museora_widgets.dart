import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class MuseoraLogo extends StatelessWidget {
  final double size;
  const MuseoraLogo({super.key, this.size = 72});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: MuseoraColors.heritageBrown,
        borderRadius: BorderRadius.circular(size * 0.22),
        border: Border.all(color: MuseoraColors.antiqueGold, width: 2.2),
        boxShadow: [
          BoxShadow(
            color: MuseoraColors.heritageBrown.withValues(alpha: 0.25),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: CustomPaint(
        painter: _TempleEmblemPainter(),
      ),
    );
  }
}

class _TempleEmblemPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final goldPaint = Paint()
      ..color = MuseoraColors.antiqueGold
      ..style = PaintingStyle.fill;
    final creamPaint = Paint()
      ..color = MuseoraColors.ivoryCream
      ..style = PaintingStyle.fill;

    final pad = size.width * 0.18;
    final w = size.width - pad * 2;

    final pediment = Path()
      ..moveTo(size.width / 2, pad)
      ..lineTo(pad, pad + w * 0.28)
      ..lineTo(size.width - pad, pad + w * 0.28)
      ..close();
    canvas.drawPath(pediment, goldPaint);

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(pad, size.height - pad - w * 0.12, w, w * 0.12),
        const Radius.circular(2),
      ),
      goldPaint,
    );

    final colW = w * 0.16;
    final colY = pad + w * 0.34;
    final colH = w * 0.46;
    for (int i = 0; i < 3; i++) {
      final cx = pad + w * (0.1 + i * 0.32);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(cx, colY, colW, colH),
          const Radius.circular(2),
        ),
        creamPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class AssetBannerImage extends StatelessWidget {
  final String assetPath;
  final double height;
  final BorderRadius? borderRadius;

  const AssetBannerImage({
    super.key,
    required this.assetPath,
    this.height = 160,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final child = assetPath.isNotEmpty
        ? Image.asset(
            assetPath,
            height: height,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => _fallback(context),
          )
        : _fallback(context);

    if (borderRadius != null) {
      return ClipRRect(borderRadius: borderRadius!, child: child);
    }
    return child;
  }

  Widget _fallback(BuildContext context) {
    return Container(
      height: height,
      width: double.infinity,
      color: MuseoraColors.heritageBrown.withValues(alpha: 0.15),
      child: const Icon(Icons.account_balance,
          size: 48, color: MuseoraColors.heritageBrown),
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  const SectionHeader({
    super.key,
    required this.title,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              title,
              style: Theme.of(context).textTheme.titleLarge,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (actionLabel != null && onAction != null)
            TextButton(
              onPressed: onAction,
              child: Text(actionLabel!),
            ),
        ],
      ),
    );
  }
}

IconData categoryIconFromName(String name) {
  switch (name) {
    case 'account_balance':
      return Icons.account_balance_outlined;
    case 'palette':
      return Icons.palette_outlined;
    case 'monetization_on':
      return Icons.monetization_on_outlined;
    case 'coffee':
      return Icons.local_cafe_outlined;
    case 'menu_book':
      return Icons.menu_book_outlined;
    case 'checkroom':
      return Icons.checkroom_outlined;
    case 'music_note':
      return Icons.music_note_outlined;
    case 'temple_hindu':
      return Icons.temple_hindu_outlined;
    case 'auto_stories':
      return Icons.auto_stories_outlined;
    default:
      return Icons.public_outlined;
  }
}
