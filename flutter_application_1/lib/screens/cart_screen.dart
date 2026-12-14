import 'package:material_ui/material_ui.dart';

import '../models/cart_item.dart';
import '../theme/app_theme.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({
    super.key,
    required this.items,
    required this.onBack,
    required this.onCheckout,
    required this.onQuantityChanged,
    required this.onRemove,
  });

  final List<CartItem> items;
  final VoidCallback onBack;
  final VoidCallback onCheckout;
  final void Function(CartItem item, int change) onQuantityChanged;
  final ValueChanged<CartItem> onRemove;

  int get _subtotal => items.fold(0, (total, item) => total + item.totalPrice);
  int get _delivery => _subtotal >= 75000 || _subtotal == 0 ? 0 : 10000;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1050),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextButton.icon(
                  onPressed: onBack,
                  icon: const Icon(Icons.arrow_back_rounded),
                  label: const Text('Lanjut belanja'),
                ),
                const SizedBox(height: 8),
                Text(
                  'Keranjang belanja',
                  style: Theme.of(context).textTheme.headlineMedium
                      ?.copyWith(fontSize: 34),
                ),
                const SizedBox(height: 20),
                if (items.isEmpty)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(34),
                    decoration: BoxDecoration(
                      color: AppColors.paper,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.shopping_bag_outlined,
                          size: 50,
                          color: AppColors.matcha,
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Keranjangmu masih kosong',
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text('Yuk, temukan matcha favoritmu.'),
                        const SizedBox(height: 17),
                        FilledButton(
                          onPressed: onBack,
                          child: const Text('Jelajahi menu'),
                        ),
                      ],
                    ),
                  )
                else
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final narrow = constraints.maxWidth < 760;
                      final listing = Column(
                        children: items
                            .map(
                              (item) =>
                                  _cartItem(context, item, narrow: narrow),
                            )
                            .toList(),
                      );
                      final summary = _summary(context);
                      return narrow
                          ? Column(
                              children: [
                                listing,
                                const SizedBox(height: 15),
                                summary,
                              ],
                            )
                          : Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(flex: 7, child: listing),
                                const SizedBox(width: 20),
                                Expanded(flex: 4, child: summary),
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

  Widget _cartItem(
    BuildContext context,
    CartItem item, {
    required bool narrow,
  }) {
    final details = Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.product.category.toUpperCase(),
            style: const TextStyle(
              color: AppColors.matcha,
              fontSize: 9,
              letterSpacing: 1,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            item.product.name,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
          ),
          const SizedBox(height: 3),
          Row(
            children: [
              const Icon(Icons.star, color: Color(0xFFE9B24D), size: 14),
              const SizedBox(width: 3),
              Text(
                item.product.rating.toStringAsFixed(1),
                style: const TextStyle(fontSize: 11),
              ),
            ],
          ),
          const SizedBox(height: 5),
          Text(
            item.product.description,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.muted,
              fontSize: 11,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            '${item.size} · ${item.sugar} sugar · ${item.ice}',
            style: const TextStyle(fontSize: 11),
          ),
          const SizedBox(height: 8),
          Text(
            formatRupiah(item.unitPrice),
            style: const TextStyle(
              color: AppColors.forest,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              _quantityControl(
                icon: Icons.remove,
                onTap: () => onQuantityChanged(item, -1),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  '${item.quantity}',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
              _quantityControl(
                icon: Icons.add,
                onTap: () => onQuantityChanged(item, 1),
              ),
              const Spacer(),
              IconButton(
                onPressed: () => onRemove(item),
                tooltip: 'Hapus produk',
                icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
              ),
            ],
          ),
        ],
      ),
    );
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.paper,
        border: Border.all(color: AppColors.sage),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Image.network(
              item.product.imageUrl,
              width: narrow ? 78 : 104,
              height: narrow ? 90 : 104,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Container(
                width: narrow ? 78 : 104,
                height: narrow ? 90 : 104,
                color: AppColors.sage,
              ),
            ),
          ),
          const SizedBox(width: 14),
          details,
        ],
      ),
    );
  }

  Widget _summary(BuildContext context) => Container(
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: AppColors.paper,
      borderRadius: BorderRadius.circular(22),
      border: Border.all(color: AppColors.sage),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Ringkasan pesanan',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 17),
        _priceLine('Subtotal', _subtotal),
        const SizedBox(height: 10),
        _priceLine('Pengiriman', _delivery),
        if (_delivery == 0 && _subtotal >= 75000)
          const Padding(
            padding: EdgeInsets.only(top: 5),
            child: Text(
              'Gratis ongkir untuk pesanan min. Rp75.000',
              style: TextStyle(color: AppColors.matcha, fontSize: 11),
            ),
          ),
        const Divider(height: 25),
        _priceLine('Total', _subtotal + _delivery, bold: true),
        const SizedBox(height: 17),
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            onPressed: items.isEmpty ? null : onCheckout,
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.forest,
              padding: const EdgeInsets.all(16),
            ),
            child: const Text('Lanjut Checkout'),
          ),
        ),
      ],
    ),
  );

  Widget _quantityControl({
    required IconData icon,
    required VoidCallback onTap,
  }) => SizedBox(
    width: 30,
    height: 30,
    child: IconButton(
      padding: EdgeInsets.zero,
      onPressed: onTap,
      icon: Icon(icon, size: 16),
      style: IconButton.styleFrom(
        foregroundColor: AppColors.forest,
        backgroundColor: AppColors.sage.withValues(alpha: .5),
      ),
    ),
  );

  Widget _priceLine(String label, int amount, {bool bold = false}) => Row(
    children: [
      Expanded(
        child: Text(
          label,
          style: TextStyle(
            color: AppColors.ink,
            fontWeight: bold ? FontWeight.w700 : null,
          ),
        ),
      ),
      Text(
        formatRupiah(amount),
        style: TextStyle(
          color: AppColors.ink,
          fontWeight: bold ? FontWeight.w800 : FontWeight.w500,
          fontSize: bold ? 17 : 14,
        ),
      ),
    ],
  );
}
