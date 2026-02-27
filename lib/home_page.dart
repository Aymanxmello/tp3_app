import 'package:flutter/material.dart';
import 'item_home.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const Color _orange = Color(0xFFE8650A);
  static const Color _cream  = Color(0xFFFAF3E8);
  static const Color _brown  = Color(0xFF2C1A0E);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _cream,
      body: CustomScrollView(
        slivers: [

          // ── SliverAppBar ─────────────────────────────────────────────
          SliverAppBar(
            floating: true,
            snap: true,
            backgroundColor: _cream,
            elevation: 0,
            expandedHeight: 130,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                color: _cream,
                padding: const EdgeInsets.fromLTRB(20, 60, 20, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Bonjour 👋',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.brown.shade300,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const Text(
                              'Trouvez votre maison',
                              style: TextStyle(
                                fontFamily: 'Georgia',
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                                color: _brown,
                                letterSpacing: -0.5,
                              ),
                            ),
                          ],
                        ),
                        Container(
                          width: 44, height: 44,
                          decoration: BoxDecoration(
                            color: _orange,
                            borderRadius: BorderRadius.circular(14),
                            boxShadow: [
                              BoxShadow(color: _orange.withOpacity(0.35), blurRadius: 12, offset: const Offset(0, 4)),
                            ],
                          ),
                          child: const Icon(Icons.notifications_rounded, color: Colors.white, size: 20),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          // ── Category chips ────────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 0, 16),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _chip('Tous', selected: true),
                    _chip('Appartements'),
                    _chip('Villas'),
                    _chip('Studios'),
                    _chip('Bureaux'),
                  ],
                ),
              ),
            ),
          ),

          // ── Section title ─────────────────────────────────────────────
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Annonces récentes',
                    style: TextStyle(
                      fontFamily: 'Georgia',
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: _brown,
                    ),
                  ),
                  Text(
                    'Voir tout',
                    style: TextStyle(
                      fontSize: 13,
                      color: _orange,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 12)),

          // ── ListView (ItemHome list) ───────────────────────────────────
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const ItemHome(
                  price: '500 dt par mois',
                  subtitle: 's+1, 50m² · Paris 10e',
                  description:
                      'Situé à Paris, à moins de 700 mètres de la gare du Nord et à moins de 1 km de la gare de l\'Est.',
                  imagePath: 'assets/home1.jpeg',
                ),
                const ItemHome(
                  price: '850 dt par mois',
                  subtitle: 's+2, 75m² · Tunis Centre',
                  description:
                      'Appartement moderne avec vue panoramique, cuisine entièrement équipée et parking inclus.',
                  imagePath: 'assets/home1.jpeg',
                  accentColor: Color(0xFFD45A06),
                ),
                const ItemHome(
                  price: '1 200 dt par mois',
                  subtitle: 's+3, 110m² · Hammamet',
                  description:
                      'Villa avec accès direct à la plage, piscine privée et jardin paysager. Sécurité 24h/24.',
                  imagePath: 'assets/home1.jpeg',
                  accentColor: Color(0xFFFA8C2A),
                ),
                const SizedBox(height: 20),
              ]),
            ),
          ),

        ],
      ),
    );
  }

  // Category chip
  Widget _chip(String label, {bool selected = false}) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
        decoration: BoxDecoration(
          color: selected ? _orange : Colors.white,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: selected ? _orange : const Color(0xFFEEE0D0),
          ),
          boxShadow: selected
              ? [BoxShadow(color: _orange.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 3))]
              : [],
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: selected ? Colors.white : const Color(0xFF8C6A52),
          ),
        ),
      ),
    );
  }
}
