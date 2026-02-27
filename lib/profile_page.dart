import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  static const Color _orange = Color(0xFFE8650A);
  static const Color _cream  = Color(0xFFFAF3E8);
  static const Color _brown  = Color(0xFF2C1A0E);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _cream,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 72, 20, 32),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
              ),
              child: Column(
                children: [
                  Container(
                    width: 88, height: 88,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF3E8),
                      shape: BoxShape.circle,
                      border: Border.all(color: _orange, width: 3),
                    ),
                    child: const Icon(Icons.person_rounded, size: 44, color: _orange),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'Mohamed Ali',
                    style: TextStyle(fontFamily: 'Georgia', fontSize: 22, fontWeight: FontWeight.w700, color: _brown),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'ali@email.com',
                    style: TextStyle(fontSize: 14, color: Color(0xFF8C6A52)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Options
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  _tile(Icons.favorite_rounded,       'Mes favoris',       '3 biens sauvegardés'),
                  _tile(Icons.history_rounded,         'Historique',        '7 consultations'),
                  _tile(Icons.notifications_rounded,  'Notifications',     'Activées'),
                  _tile(Icons.settings_rounded,        'Paramètres',        'Compte et sécurité'),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.logout_rounded, size: 18),
                      label: const Text('Se déconnecter', style: TextStyle(fontWeight: FontWeight.w700)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _orange,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        elevation: 0,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _tile(IconData icon, String title, String sub) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFEEE0D0)),
      ),
      child: ListTile(
        leading: Container(
          width: 42, height: 42,
          decoration: BoxDecoration(
            color: const Color(0xFFFFF3E8),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: _orange, size: 20),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14, color: _brown)),
        subtitle: Text(sub, style: const TextStyle(fontSize: 12, color: Color(0xFF8C6A52))),
        trailing: const Icon(Icons.chevron_right_rounded, color: Color(0xFFBBA898)),
      ),
    );
  }
}
