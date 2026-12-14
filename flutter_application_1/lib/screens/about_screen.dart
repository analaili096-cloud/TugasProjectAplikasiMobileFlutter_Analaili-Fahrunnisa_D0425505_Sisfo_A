import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: Padding(
            padding: const EdgeInsets.all(26),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _eyebrow('OUR STORY'),
                const SizedBox(height: 10),
                Text(
                  'A slower, greener\\nkind of day.',
                  style: Theme.of(context).textTheme.headlineLarge
                      ?.copyWith(fontSize: 54),
                ),
                const SizedBox(height: 22),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final narrow = constraints.maxWidth < 680;
                    final story = const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'MATCHA HOUSE lahir dari kecintaan pada ritual sederhana: menyeduh secangkir matcha dengan penuh perhatian. Kami ingin membawa rasa autentik Jepang lebih dekat, dalam suasana yang hangat dan terasa seperti rumah.',
                          style: TextStyle(fontSize: 16),
                        ),
                        SizedBox(height: 15),
                        Text(
                          'Setiap cangkir dibuat setelah dipesan, menggunakan matcha pilihan dari kebun teh Uji. Kami percaya, kebaikan bahan dan proses yang tulus akan terasa di setiap tegukan.',
                          style: TextStyle(fontSize: 14),
                        ),
                      ],
                    );
                    final photo = ClipRRect(
                      borderRadius: BorderRadius.circular(26),
                      child: Image.network(
                        'https://images.unsplash.com/photo-1544787219-7f47ccb76574?auto=format&fit=crop&w=1200&q=85',
                        fit: BoxFit.cover,
                        height: 330,
                        width: double.infinity,
                        errorBuilder: (_, _, _) => Container(
                          height: 330,
                          color: AppColors.sage,
                          child: const Icon(
                            Icons.spa_rounded,
                            color: AppColors.forest,
                            size: 70,
                          ),
                        ),
                      ),
                    );
                    return narrow
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              story,
                              const SizedBox(height: 25),
                              photo,
                            ],
                          )
                        : Row(
                            children: [
                              Expanded(child: story),
                              const SizedBox(width: 38),
                              Expanded(child: photo),
                            ],
                          );
                  },
                ),
                const SizedBox(height: 35),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final principles = [
                      (
                        Icons.spa_outlined,
                        'Filosofi',
                        'Hadir seutuhnya di momen ini. Setiap cangkir adalah jeda kecil untuk menikmati hari.',
                      ),
                      (
                        Icons.visibility_outlined,
                        'Visi',
                        'Menjadi rumah matcha yang menghubungkan lebih banyak orang dengan tradisi teh Jepang.',
                      ),
                      (
                        Icons.favorite_border_rounded,
                        'Misi',
                        'Menyajikan matcha berkualitas dengan proses yang jujur, ramah, dan penuh perhatian.',
                      ),
                    ];
                    final cards = principles
                        .map(
                          (item) => _principleCard(item.$1, item.$2, item.$3),
                        )
                        .toList();
                    if (constraints.maxWidth < 600) {
                      return Column(
                        children: [
                          for (
                            var index = 0;
                            index < cards.length;
                            index++
                          ) ...[
                            cards[index],
                            if (index < cards.length - 1)
                              const SizedBox(height: 16),
                          ],
                        ],
                      );
                    }
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (var index = 0; index < cards.length; index++) ...[
                          Expanded(child: cards[index]),
                          if (index < cards.length - 1)
                            const SizedBox(width: 16),
                        ],
                      ],
                    );
                  },
                ),
                const SizedBox(height: 26),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final narrow = constraints.maxWidth < 700;
                    final buyerRules = _ruleCard(
                      context,
                      icon: Icons.shopping_bag_outlined,
                      title: 'Aturan Pembeli',
                      rules: const [
                        'Pilih produk, ukuran, level gula, dan es sesuai kebutuhan.',
                        'Pastikan jumlah pesanan dan alamat pengiriman sudah benar.',
                        'Selesaikan pembayaran dan tunggu konfirmasi pesanan.',
                        'Hubungi penjual jika pesanan mengalami kendala.',
                      ],
                    );
                    final sellerRules = _ruleCard(
                      context,
                      icon: Icons.storefront_outlined,
                      title: 'Aturan Penjual',
                      rules: const [
                        'Sajikan informasi produk, harga, dan stok dengan jelas.',
                        'Proses pesanan sesuai pilihan pembeli secara tepat dan higienis.',
                        'Konfirmasi pesanan dan berikan pembaruan status pengiriman.',
                        'Tangani keluhan pembeli dengan ramah dan profesional.',
                      ],
                    );
                    return narrow
                        ? Column(
                            children: [
                              buyerRules,
                              const SizedBox(height: 16),
                              sellerRules,
                            ],
                          )
                        : Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(child: buyerRules),
                              const SizedBox(width: 16),
                              Expanded(child: sellerRules),
                            ],
                          );
                  },
                ),
                const SizedBox(height: 26),
                Container(
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    color: AppColors.sage.withValues(alpha: .45),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.verified_outlined, color: AppColors.forest),
                      SizedBox(width: 14),
                      Expanded(
                        child: Text(
                          'Daun teh pilihan · Digiling perlahan · Dibuat fresh setiap hari',
                          style: TextStyle(
                            color: AppColors.forest,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _eyebrow(String text) => Text(
    text,
    style: const TextStyle(
      color: AppColors.matcha,
      fontWeight: FontWeight.w800,
      letterSpacing: 2,
      fontSize: 11,
    ),
  );

  Widget _principleCard(IconData icon, String title, String description) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppColors.paper,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.sage),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: AppColors.matcha),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 7),
          Text(description, style: const TextStyle(fontSize: 12, height: 1.4)),
        ],
      ),
    );
  }

  Widget _ruleCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required List<String> rules,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppColors.paper,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.sage),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.sage.withValues(alpha: .55),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: AppColors.forest),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ...rules.map(
            (rule) => Padding(
              padding: const EdgeInsets.only(bottom: 9),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.check_circle_outline_rounded,
                    size: 18,
                    color: AppColors.matcha,
                  ),
                  const SizedBox(width: 9),
                  Expanded(
                    child: Text(rule, style: const TextStyle(fontSize: 13)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
