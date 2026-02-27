import 'package:flutter/material.dart';

class ItemHome extends StatefulWidget {
  final String price;
  final String subtitle;
  final String description;
  final String imagePath;
  final Color? accentColor;

  const ItemHome({
    super.key,
    this.price = '500 dt par mois',
    this.subtitle = 's+1, 50m²',
    this.description =
        'Situé à Paris, à moins de 700 mètres de la gare du Nord et à moins de 1 km de la gare de l\'Est.',
    this.imagePath = 'assets/images/img1.jpg',
    this.accentColor,
  });

  @override
  State<ItemHome> createState() => _ItemHomeState();
}

class _ItemHomeState extends State<ItemHome> {
  bool _isFavorite = false;

  // ── Orange principal ───────────────────────────────────────────────────
  static const Color _orange = Color(0xFFE8650A);
  static const Color _orangeLight = Color(0xFFFFF3E8);
  static const Color _cream = Color(0xFFFDF6EC);
  static const Color _brown = Color(0xFF2C1A0E);
  static const Color _brownLight = Color(0xFF8C6A52);

  @override
  Widget build(BuildContext context) {
    final Color accent = widget.accentColor ?? _orange;

    return Card(
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: const Color(0xFFEEE0D0), width: 1),
      ),
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── ListTile ────────────────────────────────────────────────
          ListTile(
            contentPadding: const EdgeInsets.fromLTRB(18, 14, 14, 0),
            leading: Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: _orangeLight,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: accent.withOpacity(0.2)),
              ),
              child: Icon(Icons.home_work_rounded, color: accent, size: 22),
            ),
            title: Text(
              widget.price,
              style: TextStyle(
                fontFamily: 'Georgia',
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: _brown,
                letterSpacing: -0.3,
              ),
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(
                widget.subtitle,
                style: TextStyle(
                  fontSize: 13,
                  color: _brownLight,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            trailing: GestureDetector(
              onTap: () => setState(() => _isFavorite = !_isFavorite),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: _isFavorite ? accent.withOpacity(0.12) : _cream,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: _isFavorite
                        ? accent.withOpacity(0.4)
                        : const Color(0xFFEEE0D0),
                  ),
                ),
                child: Icon(
                  _isFavorite
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  color: _isFavorite ? accent : _brownLight,
                  size: 20,
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          // ── Container > Image.asset ─────────────────────────────────
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            height: 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              color: _orangeLight,
            ),
            clipBehavior: Clip.antiAlias,
            child: Stack(
              fit: StackFit.expand,
              children: [
                // Image
                Image.asset(
                  widget.imagePath,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    color: _orangeLight,
                    child: Center(
                      child: Icon(
                        Icons.home_rounded,
                        size: 64,
                        color: accent.withOpacity(0.3),
                      ),
                    ),
                  ),
                ),
                // Gradient overlay bottom
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 80,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.45),
                        ],
                      ),
                    ),
                  ),
                ),
                // Badge DISPONIBLE
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: accent,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: accent.withOpacity(0.35),
                          blurRadius: 10,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: const Text(
                      'DISPIBLE',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.8,
                      ),
                    ),
                  ),
                ),
                // Pills bottom-left
                Positioned(
                  bottom: 12,
                  left: 12,
                  child: Row(
                    children: [
                      _buildPill('🛏 2 ch.'),
                      const SizedBox(width: 6),
                      _buildPill('📐 50m²'),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // ── Container > Text (description + padding) ────────────────
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Text(
              widget.description,
              style: TextStyle(
                fontSize: 13.5,
                color: _brownLight,
                height: 1.6,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),

          const SizedBox(height: 4),

          // ── Divider ─────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            child: Divider(color: const Color(0xFFEEE0D0), height: 1),
          ),

          // ── Align > OverflowBar > TextButton ────────────────────────
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: OverflowBar(
              alignment: MainAxisAlignment.end,
              spacing: 4,
              overflowAlignment: OverflowBarAlignment.end,
              children: [
                TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    foregroundColor: _brownLight,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Vérifier la disponibilité',
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: accent,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 10,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      shadowColor: accent.withOpacity(0.4),
                    ),
                    child: const Text(
                      'Contactez Nous',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _buildPill(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.85),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: Color(0xFF2C1A0E),
        ),
      ),
    );
  }
}
