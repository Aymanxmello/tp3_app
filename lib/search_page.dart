import 'package:flutter/material.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  static const Color _orange = Color(0xFFE8650A);
  static const Color _cream  = Color(0xFFFAF3E8);
  static const Color _brown  = Color(0xFF2C1A0E);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _cream,
      appBar: AppBar(
        backgroundColor: _cream,
        elevation: 0,
        title: const Text(
          'Rechercher',
          style: TextStyle(
            fontFamily: 'Georgia',
            fontWeight: FontWeight.w700,
            color: _brown,
            fontSize: 20,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Search bar
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFEEE0D0)),
                boxShadow: [
                  BoxShadow(color: _orange.withOpacity(0.06), blurRadius: 16, offset: const Offset(0, 4)),
                ],
              ),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Ville, quartier, code postal...',
                  hintStyle: TextStyle(color: Colors.brown.shade200, fontSize: 14),
                  prefixIcon: Icon(Icons.search_rounded, color: _orange),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),
            const SizedBox(height: 32),
            Center(
              child: Icon(Icons.search_rounded, size: 64, color: _orange.withOpacity(0.2)),
            ),
            const SizedBox(height: 12),
            const Text(
              'Recherchez votre bien idéal',
              style: TextStyle(color: Color(0xFF8C6A52), fontSize: 15),
            ),
          ],
        ),
      ),
    );
  }
}
