import 'package:material_ui/material_ui.dart';

import '../models/cart_item.dart';
import '../models/product.dart';
import '../theme/app_theme.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({
    super.key,
    required this.product,
    required this.onBack,
    required this.onAddToCart,
  });

  final Product product;
  final VoidCallback onBack;
  final AddToCartCallback onAddToCart;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  String _size = 'Medium';
  String _sugar = 'Normal';
  String _ice = 'Normal Ice';
  int _quantity = 1;

  int get _price => widget.product.price +
      (_size == 'Small' ? -3000 : _size == 'Large' ? 10000 : 0);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1080),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextButton.icon(
                  onPressed: widget.onBack,
                  icon: const Icon(Icons.arrow_back_rounded),
                  label: const Text('Kembali ke menu'),
                ),
                const SizedBox(height: 14),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final narrow = constraints.maxWidth < 720;
                    final photo = ClipRRect(
                      borderRadius: BorderRadius.circular(27),
                      child: AspectRatio(
                        aspectRatio: narrow ? 1.12 : .95,
                        child: Image.network(
                          widget.product.imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) =>
                              Container(color: AppColors.sage),
                        ),
                      ),
                    );
                    final details = _details(context);
                    return narrow
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              photo,
                              const SizedBox(height: 24),
                              details,
                            ],
                          )
                        : Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(child: photo),
                              const SizedBox(width: 42),
                              Expanded(child: details),
                            ],
                          );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _details(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        widget.product.category.toUpperCase(),
        style: const TextStyle(
          color: AppColors.matcha,
          fontSize: 10,
          letterSpacing: 1.7,
          fontWeight: FontWeight.w800,
        ),
      ),
      const SizedBox(height: 9),
      Text(
        widget.product.name,
        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
          fontSize: 34,
        ),
      ),
      const SizedBox(height: 10),
      const Row(
        children: [
          Icon(Icons.star, color: Color(0xFFE9B24D), size: 18),
          SizedBox(width: 4),
          Text('4.9  ·  Freshly made with care'),
        ],
      ),
      const SizedBox(height: 13),
      Text(widget.product.description),
      const SizedBox(height: 20),
      Text(
        formatRupiah(_price),
        style: const TextStyle(
          color: AppColors.forest,
          fontSize: 24,
          fontWeight: FontWeight.w800,
        ),
      ),
      const SizedBox(height: 19),
      _optionTitle('Pilih ukuran'),
      Wrap(
        spacing: 9,
        children: ['Small', 'Medium', 'Large'].map((size) {
          return ChoiceChip(
            label: Text(size),
            selected: _size == size,
            onSelected: (_) => setState(() => _size = size),
          );
        }).toList(),
      ),
      const SizedBox(height: 16),
      _optionTitle('Tingkat gula'),
      Wrap(
        spacing: 9,
        children: ['Less', 'Normal', 'Extra'].map((sugar) {
          return ChoiceChip(
            label: Text(sugar),
            selected: _sugar == sugar,
            onSelected: (_) => setState(() => _sugar = sugar),
          );
        }).toList(),
      ),
      const SizedBox(height: 16),
      _optionTitle('Pilihan es'),
      Wrap(
        spacing: 9,
        children: ['Normal Ice', 'Less Ice', 'No Ice'].map((ice) {
          return ChoiceChip(
            label: Text(ice),
            selected: _ice == ice,
            onSelected: (_) => setState(() => _ice = ice),
          );
        }).toList(),
      ),
      const SizedBox(height: 18),
      Row(
        children: [
          _quantityButton(
            icon: Icons.remove,
            onTap: () => setState(() {
              if (_quantity > 1) _quantity--;
            }),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Text(
              '$_quantity',
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
          _quantityButton(
            icon: Icons.add,
            onTap: () => setState(() => _quantity++),
          ),
        ],
      ),
      const SizedBox(height: 20),
      SizedBox(
        width: double.infinity,
        child: FilledButton.icon(
          onPressed: () => widget.onAddToCart(
            widget.product,
            size: _size,
            quantity: _quantity,
            sugar: _sugar,
            ice: _ice,
          ),
          icon: const Icon(Icons.shopping_bag_outlined),
          label: Text('Tambahkan ke Keranjang · ${formatRupiah(_price * _quantity)}'),
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.forest,
            padding: const EdgeInsets.symmetric(vertical: 17),
          ),
        ),
      ),
    ],
  );

  Widget _optionTitle(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 9),
    child: Text(text, style: const TextStyle(fontWeight: FontWeight.w700)),
  );

  Widget _quantityButton({
    required IconData icon,
    required VoidCallback onTap,
  }) => IconButton.outlined(
    onPressed: onTap,
    icon: Icon(icon),
    style: IconButton.styleFrom(
      foregroundColor: AppColors.forest,
      side: const BorderSide(color: AppColors.sage),
    ),
  );
}
