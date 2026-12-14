import 'package:material_ui/material_ui.dart';

import '../data/product_data.dart';
import '../models/cart_item.dart';
import '../models/product.dart';
import '../theme/app_theme.dart';
import '../widgets/category_card.dart';
import '../widgets/product_card.dart';
import '../widgets/promo_carousel.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.products,
    required this.favorites,
    required this.cartCount,
    required this.onProductTap,
    required this.onAddToCart,
    required this.onFavoriteTap,
    required this.onCartTap,
    required this.onAboutTap,
    required this.onContactTap,
  });

  final List<Product> products;
  final Set<String> favorites;
  final int cartCount;
  final ValueChanged<Product> onProductTap;
  final AddToCartCallback onAddToCart;
  final ValueChanged<Product> onFavoriteTap;
  final VoidCallback onCartTap;
  final VoidCallback onAboutTap;
  final VoidCallback onContactTap;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const _matchaSet = Product(
    id: 'matcha-set',
    name: 'Matcha & Croissant Set',
    description: 'Classic Matcha Latte dengan Matcha Croissant.',
    price: 39000,
    category: 'Matcha Set',
    imageUrl: 'https://images.unsplash.com/photo-1555507036-ab1f4038808a?auto=format&fit=crop&w=900&q=85',
  );

  final _scrollController = ScrollController();
  final _productsKey = GlobalKey();
  final _searchController = TextEditingController();
  String _category = 'Semua';
  String _query = '';

  static const _categoryIcons = <String, IconData>{
    'Semua': Icons.grid_view_rounded,
    'Matcha Latte': Icons.local_cafe_rounded,
    'Pure Matcha': Icons.eco_rounded,
    'Strawberry Matcha': Icons.local_florist_rounded,
    'Matcha Frappe': Icons.icecream_rounded,
    'Matcha Dessert': Icons.cake_rounded,
    'Matcha Snacks': Icons.bakery_dining_rounded,
  };

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _scrollToProducts() {
    final context = _productsKey.currentContext;
    if (context == null) return;
    Scrollable.ensureVisible(
      context,
      duration: const Duration(milliseconds: 550),
      curve: Curves.easeInOut,
      alignment: .03,
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredProducts = widget.products.where((product) {
      final matchesCategory =
          _category == 'Semua' || product.category == _category;
      final search = _query.trim().toLowerCase();
      final matchesSearch =
          search.isEmpty ||
          product.name.toLowerCase().contains(search) ||
          product.category.toLowerCase().contains(search);
      return matchesCategory && matchesSearch;
    }).toList();

    return SingleChildScrollView(
      controller: _scrollController,
      key: const PageStorageKey('home-scroll'),
      child: Column(
        children: [
          _hero(context),
          _section(
            context,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _sectionHeading(
                  eyebrow: 'A LITTLE SOMETHING FOR YOU',
                  title: 'Promo & cerita terbaru',
                  subtitle:
                      'Temukan alasan baru untuk menikmati matcha hari ini.',
                ),
                const SizedBox(height: 22),
                PromoCarousel(onShopTap: _scrollToProducts),
              ],
            ),
          ),
          _section(
            context,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _sectionHeading(
                  eyebrow: 'FIND YOUR FAVORITE',
                  title: 'Explore by category',
                  subtitle: 'Dari tegukan pertama hingga dessert terakhir.',
                ),
                const SizedBox(height: 20),
                SizedBox(
                  height: 108,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 10),
                    itemBuilder: (context, index) {
                      final category = categories[index];
                      return CategoryCard(
                        title: category,
                        icon: _categoryIcons[category]!,
                        selected: _category == category,
                        onTap: () {
                          setState(() => _category = category);
                          _scrollToProducts();
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          _section(
            context,
            key: _productsKey,
            color: AppColors.paper,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _sectionHeading(
                  eyebrow: 'MADE WITH CARE',
                  title: 'Our matcha menu',
                  subtitle: 'Ritual kecil yang dibuat dari bahan terbaik.',
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: categories.map((category) {
                            final selected = _category == category;
                            return Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: ChoiceChip(
                                label: Text(category),
                                selected: selected,
                                onSelected: (_) =>
                                    setState(() => _category = category),
                                selectedColor: AppColors.sage,
                                side: BorderSide.none,
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _searchController,
                  onChanged: (value) => setState(() => _query = value),
                  decoration: InputDecoration(
                    hintText: 'Cari matcha favoritmu...',
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: _query.isEmpty
                        ? null
                        : IconButton(
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _query = '');
                            },
                            icon: const Icon(Icons.close),
                          ),
                  ),
                ),
                const SizedBox(height: 22),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final width = constraints.maxWidth;
                    final columns = width > 1000
                        ? 4
                        : width > 650
                        ? 3
                        : width > 420
                        ? 2
                        : 1;
                    final cardAspectRatio = columns == 1
                        ? width / (width / 1.25 + 180)
                        : .70;
                    return GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: filteredProducts.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: columns,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 18,
                        childAspectRatio: cardAspectRatio,
                      ),
                      itemBuilder: (context, index) {
                        final product = filteredProducts[index];
                        return ProductCard(
                          product: product,
                          isFavorite: widget.favorites.contains(product.id),
                          onTap: () => widget.onProductTap(product),
                          onAdd: () => widget.onAddToCart(product),
                          onFavorite: () => widget.onFavoriteTap(product),
                        );
                      },
                    );
                  },
                ),
                if (filteredProducts.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 36),
                    child: Center(
                      child: Text(
                        'Produk tidak ditemukan. Coba kata kunci lain.',
                      ),
                    ),
                  ),
              ],
            ),
          ),
          _bestSeller(context),
          _specialOffer(context),
          _footer(context),
        ],
      ),
    );
  }

  Widget _hero(BuildContext context) {
    return _section(
      context,
      padding: const EdgeInsets.fromLTRB(24, 23, 24, 34),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final stacked = constraints.maxWidth < 900;
          final copy = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: AppColors.sage.withValues(alpha: .7),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const Text(
                  '✳  A SLOWER, GREENER KIND OF DAY',
                  style: TextStyle(
                    color: AppColors.forest,
                    fontSize: 9,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1,
                  ),
                ),
              ),
              const SizedBox(height: 22),
              Text(
                'Discover the\nMagic of Matcha',
                style: Theme.of(context).textTheme.headlineLarge
                    ?.copyWith(fontSize: stacked ? 44 : 58),
              ),
              const SizedBox(height: 17),
              const Text(
                'Nikmati kelezatan matcha premium dengan rasa autentik Jepang di setiap tegukan.',
                style: TextStyle(color: AppColors.muted, fontSize: 15),
              ),
              const SizedBox(height: 24),
              Wrap(
                spacing: 11,
                runSpacing: 10,
                children: [
                  FilledButton.icon(
                    onPressed: _scrollToProducts,
                    icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                    label: const Text('Shop Now'),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.forest,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 21,
                        vertical: 16,
                      ),
                    ),
                  ),
                  OutlinedButton(
                    onPressed: _scrollToProducts,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.forest,
                      side: const BorderSide(color: AppColors.matcha),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 16,
                      ),
                    ),
                    child: const Text('Explore Menu'),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              const Wrap(
                spacing: 2,
                runSpacing: 6,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Icon(Icons.star, color: Color(0xFFE9B24D), size: 17),
                  Icon(Icons.star, color: Color(0xFFE9B24D), size: 17),
                  Icon(Icons.star, color: Color(0xFFE9B24D), size: 17),
                  Icon(Icons.star, color: Color(0xFFE9B24D), size: 17),
                  Icon(Icons.star, color: Color(0xFFE9B24D), size: 17),
                  SizedBox(width: 8),
                  Text(
                    '4.9/5 dari pecinta matcha',
                    style: TextStyle(fontSize: 11, color: AppColors.muted),
                  ),
                ],
              ),
            ],
          );
          final image = ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: Image.network(
              'https://images.unsplash.com/photo-1515823064-d6e0c04616a7?auto=format&fit=crop&w=1400&q=90',
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Container(
                color: AppColors.sage,
                child: const Icon(
                  Icons.local_cafe_rounded,
                  size: 84,
                  color: AppColors.forest,
                ),
              ),
            ),
          );
          final noteBar = Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.paper,
              borderRadius: BorderRadius.circular(15),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x14000000),
                  blurRadius: 12,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.eco_rounded, color: AppColors.matcha, size: 20),
                SizedBox(width: 8),
                Text(
                  '100% ceremonial grade',
                  style: TextStyle(
                    color: AppColors.forest,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          );
          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1180),
              child: stacked
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        copy,
                        const SizedBox(height: 27),
                        SizedBox(
                          height: 330,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(child: image),
                              const SizedBox(height: 12),
                              noteBar,
                            ],
                          ),
                        ),
                      ],
                    )
                  : SizedBox(
                      height: 510,
                      child: Row(
                        children: [
                          Expanded(flex: 9, child: copy),
                          const SizedBox(width: 44),
                          Expanded(
                            flex: 10,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(child: image),
                                const SizedBox(height: 12),
                                noteBar,
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
            ),
          );
        },
      ),
    );
  }

  Widget _bestSeller(BuildContext context) {
    final product = widget.products.first;
    return _section(
      context,
      color: AppColors.sage.withValues(alpha: .42),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth < 680;
          return Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: AppColors.forest,
              borderRadius: BorderRadius.circular(28),
            ),
            child: compact
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _bestSellerImage(product),
                      const SizedBox(height: 20),
                      _bestSellerText(product),
                    ],
                  )
                : Row(
                    children: [
                      Expanded(child: _bestSellerImage(product)),
                      const SizedBox(width: 30),
                      Expanded(child: _bestSellerText(product)),
                    ],
                  ),
          );
        },
      ),
    );
  }

  Widget _bestSellerImage(Product product) => ClipRRect(
    borderRadius: BorderRadius.circular(20),
    child: AspectRatio(
      aspectRatio: 1.75,
      child: Image.network(
        product.imageUrl,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => Container(color: AppColors.sage),
      ),
    ),
  );

  Widget _bestSellerText(Product product) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text(
        'THE HOUSE FAVORITE',
        style: TextStyle(
          color: Color(0xFFC9D8B9),
          fontSize: 10,
          letterSpacing: 2,
          fontWeight: FontWeight.w700,
        ),
      ),
      const SizedBox(height: 12),
      const Text(
        'A little cup of\ncalm.',
        style: TextStyle(
          color: Colors.white,
          fontSize: 36,
          height: 1.07,
          fontWeight: FontWeight.w700,
        ),
      ),
      const SizedBox(height: 11),
      const Text(
        'Classic Matcha Latte kami dibuat fresh dari matcha pilihan dengan rasa umami yang lembut.',
        style: TextStyle(color: Colors.white70),
      ),
      const SizedBox(height: 16),
      Wrap(
        spacing: 15,
        runSpacing: 10,
        children: [
          Text(
            formatRupiah(product.price),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          FilledButton(
            onPressed: () => widget.onAddToCart(product),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.paper,
              foregroundColor: AppColors.forest,
            ),
            child: const Text('Order Now'),
          ),
        ],
      ),
    ],
  );

  Widget _specialOffer(BuildContext context) => _section(
    context,
    child: Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: const Color(0xFFF0E6D6),
        borderRadius: BorderRadius.circular(26),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth < 620;
          final offer = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'A LITTLE EXTRA JOY',
                style: TextStyle(
                  color: AppColors.matcha,
                  fontSize: 10,
                  letterSpacing: 1.8,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Make room for\none more treat.',
                style: TextStyle(
                  color: AppColors.forest,
                  fontSize: 30,
                  height: 1.12,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 9),
              const Text(
                'Paket Classic Matcha Latte + Matcha Croissant.',
                style: TextStyle(color: AppColors.muted, fontSize: 13),
              ),
              const SizedBox(height: 13),
              Wrap(
                spacing: 10,
                runSpacing: 8,
                children: [
                  const Text(
                    'Rp47.000',
                    style: TextStyle(
                      color: AppColors.muted,
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                  const Text(
                    'Rp39.000',
                    style: TextStyle(
                      color: AppColors.forest,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.forest,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'HEMAT 17%',
                      style: TextStyle(color: Colors.white, fontSize: 9),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () {
                  widget.onAddToCart(_matchaSet);
                },
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.forest,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 14,
                  ),
                ),
                child: const Text('Beli paket sekarang'),
              ),
            ],
          );
          final image = ClipRRect(
            borderRadius: BorderRadius.circular(19),
            child: Image.network(
              'https://images.unsplash.com/photo-1555507036-ab1f4038808a?auto=format&fit=crop&w=900&q=85',
              fit: BoxFit.cover,
              height: compact ? 200 : 245,
              width: double.infinity,
              errorBuilder: (_, _, _) => Container(
                height: 220,
                color: AppColors.sage,
                child: const Icon(Icons.bakery_dining_rounded, size: 50),
              ),
            ),
          );
          return compact
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [offer, const SizedBox(height: 20), image],
                )
              : Row(
                  children: [
                    Expanded(child: offer),
                    const SizedBox(width: 26),
                    Expanded(child: image),
                  ],
                );
        },
      ),
    ),
  );

  Widget _footer(BuildContext context) => _section(
    context,
    color: AppColors.cream,
    child: Row(
      children: [
        const Expanded(
          child: Text(
            'MATCHA HOUSE  ·  A slower, greener kind of day.',
            style: TextStyle(color: AppColors.muted, fontSize: 12),
          ),
        ),
        TextButton(onPressed: widget.onAboutTap, child: const Text('About')),
        TextButton(
          onPressed: widget.onContactTap,
          child: const Text('Contact'),
        ),
      ],
    ),
  );

  Widget _sectionHeading({
    required String eyebrow,
    required String title,
    required String subtitle,
  }) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        eyebrow,
        style: const TextStyle(
          color: AppColors.matcha,
          fontSize: 10,
          fontWeight: FontWeight.w800,
          letterSpacing: 1.7,
        ),
      ),
      const SizedBox(height: 8),
      Text(title, style: const TextStyle(fontSize: 28, height: 1.15)),
      const SizedBox(height: 7),
      Text(subtitle, style: const TextStyle(fontSize: 13)),
    ],
  );

  Widget _section(
    BuildContext context, {
    required Widget child,
    Color color = AppColors.cream,
    EdgeInsetsGeometry padding = const EdgeInsets.symmetric(
      horizontal: 24,
      vertical: 34,
    ),
    Key? key,
  }) => Container(
    key: key,
    width: double.infinity,
    color: color,
    padding: padding,
    child: Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1180),
        child: child,
      ),
    ),
  );
}
