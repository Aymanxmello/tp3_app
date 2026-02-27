import 'package:flutter/material.dart';

class ChatPage extends StatelessWidget {
  const ChatPage({super.key});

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
          'Messages',
          style: TextStyle(fontFamily: 'Georgia', fontWeight: FontWeight.w700, color: _brown, fontSize: 20),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF3E8),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.chat_bubble_outline_rounded, size: 48, color: _orange),
            ),
            const SizedBox(height: 16),
            const Text(
              'Aucun message',
              style: TextStyle(fontFamily: 'Georgia', fontSize: 20, fontWeight: FontWeight.w700, color: _brown),
            ),
            const SizedBox(height: 8),
            const Text(
              'Contactez un propriétaire\npour commencer',
              textAlign: TextAlign.center,
              style: TextStyle(color: Color(0xFF8C6A52), fontSize: 14, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}
