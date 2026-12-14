import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class PromoCarousel extends StatefulWidget {
  const PromoCarousel({super.key, required this.onShopTap});

  final VoidCallback onShopTap;

  @override
  State<PromoCarousel> createState() => _PromoCarouselState();
}

class _PromoCarouselState extends State<PromoCarousel> {
  final PageController _controller = PageController(viewportFraction: .92);
  Timer? _timer;
  int _current = 0;

  static const _promos = [
    (
      eyebrow: 'WELCOME TREAT',
      title: 'First sip,\n20% off.',
      detail: 'Diskon 20% untuk pesanan pertamamu.',
      tag: 'HEMAT 20%',
      image: 'https://images.unsplash.com/photo-1515823064-d6e0c04616a7?auto=format&fit=crop&w=800&q=85',
      color: Color(0xFF526B50),
    ),
    (
      eyebrow: 'SHARE THE GOODNESS',
      title: 'Buy 1, get 1\nmatcha latte.',
      detail: 'Ajak teman menikmati matcha favorit.',
      tag: 'BUY 1 GET 1',
      image: 'https://images.unsplash.com/photo-1556679343-c7306c1976bc?auto=format&fit=crop&w=800&q=85',
      color: Color(0xFF8A6658),
    ),
    (
      eyebrow: 'WEEKEND RITUAL',
      title: 'A little treat\nfor your weekend.',
      detail: 'Nikmati special weekend matcha deal.',
      tag: 'WEEKEND DEAL',
      image: 'https://images.unsplash.com/photo-1544787219-7f47ccb76574?auto=format&fit=crop&w=800&q=85',
      color: Color(0xFF777D5D),
    ),
    (
      eyebrow: 'MATCHA & DESSERT',
      title: 'Your perfect\npairing awaits.',
      detail: 'Paket matcha dan dessert lebih hemat.',
      tag: 'COMBO DEAL',
      image: 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?auto=format&fit=crop&w=800&q=85',
      color: Color(0xFF806752),
    ),
    (
      eyebrow: 'GOODNESS AT YOUR DOOR',
      title: 'Delivery is on us.',
      detail: 'Gratis ongkir untuk pembelian minimal Rp75.000.',
      tag: 'FREE DELIVERY',
      image: 'https://images.unsplash.com/photo-1546173159-315724a31696?auto=format&fit=crop&w=800&q=85',
      color: Color(0xFF526B50),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 5), (_) {
      if (!_controller.hasClients) return;
      final next = (_current + 1) % _promos.length;
      _controller.animateToPage(
        next,
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeOutCubic,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < 600;
    return Column(
      children: [
        SizedBox(
          height: compact ? 320 : 224,
          child: PageView.builder(
            controller: _controller,
            itemCount: _promos.length,
            onPageChanged: (index) => setState(() => _current = index),
            itemBuilder: (context, index) {
              final promo = _promos[index];
              return Padding(
                padding: const EdgeInsets.only(right: 14),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        promo.image,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) =>
                            Container(color: promo.color),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              promo.color.withValues(alpha: .96),
                              promo.color.withValues(alpha: .7),
                              Colors.transparent,
                            ],
                            stops: const [0, .54, 1],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(26, 22, 20, 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              promo.eyebrow,
                              style: const TextStyle(
                                color: Colors.white70,
                                letterSpacing: 1.8,
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 9),
                            Text(
                              promo.title,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 26,
                                height: 1.05,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 7),
                            Text(
                              promo.detail,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                              ),
                            ),
                            const Spacer(),
                            Wrap(
                              spacing: 11,
                              runSpacing: 8,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                FilledButton(
                                  onPressed: widget.onShopTap,
                                  style: FilledButton.styleFrom(
                                    backgroundColor: AppColors.paper,
                                    foregroundColor: AppColors.forest,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 17,
                                      vertical: 12,
                                    ),
                                  ),
                                  child: const Text('Lihat Promo'),
                                ),
                                Text(
                                  promo.tag,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    letterSpacing: 1,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(_promos.length, (index) {
            return GestureDetector(
              onTap: () => _controller.animateToPage(
                index,
                duration: const Duration(milliseconds: 350),
                curve: Curves.easeOut,
              ),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: _current == index ? 21 : 7,
                height: 7,
                margin: const EdgeInsets.symmetric(horizontal: 3),
                decoration: BoxDecoration(
                  color: _current == index ? AppColors.forest : AppColors.sage,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}
