import 'package:material_ui/material_ui.dart';

import '../data/payment_details.dart';
import '../models/cart_item.dart';
import '../models/store_order.dart';
import '../theme/app_theme.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({
    super.key,
    required this.items,
    required this.onBack,
    required this.onOrderPlaced,
  });

  final List<CartItem> items;
  final VoidCallback onBack;
  final ValueChanged<StoreOrder> onOrderPlaced;

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  String _payment = 'Cash on delivery';

  int get _subtotal =>
      widget.items.fold(0, (total, item) => total + item.totalPrice);
  int get _delivery => _subtotal >= 75000 ? 0 : 10000;
  int get _total => _subtotal + _delivery;
  bool get _paymentConfigured =>
      _payment != 'QRIS' || PaymentDetails.qrisQrAssetPath.isNotEmpty;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  void _placeOrder() {
    if (widget.items.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Keranjang masih kosong.')));
      return;
    }
    if (!_formKey.currentState!.validate()) return;
    final order = StoreOrder(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      customerName: _nameController.text.trim(),
      phone: _phoneController.text.trim(),
      address: _addressController.text.trim(),
      paymentMethod: _payment,
      items: widget.items
          .map(
            (item) => StoreOrderItem(
              productName: item.product.name,
              quantity: item.quantity,
              size: item.size,
              sugar: item.sugar,
              ice: item.ice,
              totalPrice: item.totalPrice,
            ),
          )
          .toList(),
      subtotal: _subtotal,
      delivery: _delivery,
      total: _total,
    );
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        icon: const Icon(
          Icons.check_circle_outline_rounded,
          color: AppColors.matcha,
          size: 48,
        ),
        title: const Text('Pesanan berhasil dibuat!'),
        content: Text(
          'Terima kasih, ${_nameController.text.trim()}. Pesananmu sedang kami siapkan.',
        ),
        actions: [
          FilledButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              widget.onOrderPlaced(order);
            },
            child: const Text('Lihat riwayat pesanan'),
          ),
        ],
      ),
    );
  }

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
                  onPressed: widget.onBack,
                  icon: const Icon(Icons.arrow_back_rounded),
                  label: const Text('Kembali ke keranjang'),
                ),
                const SizedBox(height: 8),
                Text(
                  'Checkout',
                  style: Theme.of(context).textTheme.headlineMedium
                      ?.copyWith(fontSize: 34),
                ),
                const SizedBox(height: 21),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final narrow = constraints.maxWidth < 760;
                    final form = _customerForm();
                    final summary = _orderSummary();
                    return narrow
                        ? Column(
                            children: [
                              form,
                              const SizedBox(height: 16),
                              summary,
                            ],
                          )
                        : Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(flex: 6, child: form),
                              const SizedBox(width: 20),
                              Expanded(flex: 5, child: summary),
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

  Widget _customerForm() => Container(
    padding: const EdgeInsets.all(22),
    decoration: _cardDecoration(),
    child: Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Informasi pengiriman',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 17),
          TextFormField(
            controller: _nameController,
            textCapitalization: TextCapitalization.words,
            decoration: const InputDecoration(labelText: 'Nama pelanggan'),
            validator: (value) => value == null || value.trim().isEmpty
                ? 'Nama wajib diisi'
                : null,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _phoneController,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(
              labelText: 'Nomor WhatsApp',
              hintText: '08xxxxxxxxxx',
            ),
            validator: (value) {
              final phone = value?.replaceAll(RegExp(r'[\s-]'), '') ?? '';
              if (!RegExp(r'^\+?[\d]{9,15}$').hasMatch(phone)) {
                return 'Masukkan nomor WhatsApp yang valid';
              }
              return null;
            },
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _addressController,
            minLines: 3,
            maxLines: 4,
            decoration: const InputDecoration(
              labelText: 'Alamat pengiriman',
              alignLabelWithHint: true,
            ),
            validator: (value) => value == null || value.trim().isEmpty
                ? 'Alamat wajib diisi'
                : null,
          ),
          const SizedBox(height: 19),
          const Text(
            'Metode pembayaran',
            style: TextStyle(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 9),
          RadioGroup<String>(
            groupValue: _payment,
            onChanged: (value) => setState(() => _payment = value!),
            child: Column(
              children: ['Cash on delivery', 'QRIS']
                  .map(
                    (method) => Material(
                      type: MaterialType.transparency,
                      child: RadioListTile<String>(
                        value: method,
                        contentPadding: EdgeInsets.zero,
                        dense: true,
                        activeColor: AppColors.forest,
                        title: Text(
                          method,
                          style: const TextStyle(fontSize: 13),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          if (_payment != 'Cash on delivery') ...[
            const SizedBox(height: 12),
            _paymentInformation(),
          ],
        ],
      ),
    ),
  );

  Widget _paymentInformation() {
    return _paymentCard(
      title: 'Pembayaran QRIS',
      child: Column(
        children: [
          const Text(
            'Pindai QR ini menggunakan aplikasi e-wallet atau mobile banking.',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          if (PaymentDetails.qrisQrAssetPath.isEmpty)
            _unconfiguredMessage(
              'QRIS resmi toko belum dikonfigurasi. Pesanan belum dapat dibuat dengan metode ini.',
            )
          else
            _qrImage(PaymentDetails.qrisQrAssetPath),
        ],
      ),
    );
  }

  Widget _paymentCard({required String title, required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.sage.withValues(alpha: .28),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.sage),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: AppColors.forest,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }

  Widget _unconfiguredMessage(String message) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Icon(Icons.info_outline_rounded, color: AppColors.matcha, size: 19),
      const SizedBox(width: 8),
      Expanded(child: Text(message, style: const TextStyle(fontSize: 12))),
    ],
  );

  Widget _qrImage(String assetPath) => ClipRRect(
    borderRadius: BorderRadius.circular(12),
    child: Image.asset(
      assetPath,
      width: 200,
      height: 200,
      fit: BoxFit.contain,
      errorBuilder: (_, _, _) => _unconfiguredMessage(
        'QR tidak dapat dimuat. Pastikan aset terdaftar di pubspec.yaml.',
      ),
    ),
  );

  Widget _orderSummary() => Container(
    padding: const EdgeInsets.all(22),
    decoration: _cardDecoration(),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Ringkasan pesanan',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 13),
        if (widget.items.isEmpty)
          const Text('Belum ada produk di keranjang.')
        else
          ...widget.items.map((item) => _checkoutItem(item)),
        const Divider(height: 24),
        _priceLine('Subtotal', _subtotal),
        const SizedBox(height: 9),
        _priceLine('Pengiriman', _delivery),
        const Divider(height: 24),
        _priceLine('Total pembayaran', _total, bold: true),
        const SizedBox(height: 17),
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: _paymentConfigured ? _placeOrder : null,
            icon: const Icon(Icons.check_rounded),
            label: const Text('Buat Pesanan'),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.forest,
              padding: const EdgeInsets.all(16),
            ),
          ),
        ),
        if (!_paymentConfigured) ...[
          const SizedBox(height: 8),
          const Text(
            'Pilih metode lain atau lengkapi data pembayaran toko.',
            style: TextStyle(color: AppColors.muted, fontSize: 12),
            textAlign: TextAlign.center,
          ),
        ],
      ],
    ),
  );

  BoxDecoration _cardDecoration() => BoxDecoration(
    color: AppColors.paper,
    borderRadius: BorderRadius.circular(22),
    border: Border.all(color: AppColors.sage),
  );

  Widget _checkoutItem(CartItem item) => Container(
    margin: const EdgeInsets.only(bottom: 10),
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: AppColors.sage.withValues(alpha: .7)),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.network(
            item.product.imageUrl,
            width: 64,
            height: 76,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => Container(
              width: 64,
              height: 76,
              color: AppColors.sage,
              child: const Icon(Icons.local_cafe_outlined),
            ),
          ),
        ),
        const SizedBox(width: 11),
        Expanded(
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
                style: const TextStyle(fontWeight: FontWeight.w700),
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
              const SizedBox(height: 6),
              Text(
                '${item.size} · ${item.sugar} sugar · ${item.ice}',
                style: const TextStyle(fontSize: 11),
              ),
              const SizedBox(height: 5),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      '${item.quantity} × ${formatRupiah(item.unitPrice)}',
                      style: const TextStyle(
                        color: AppColors.muted,
                        fontSize: 11,
                      ),
                    ),
                  ),
                  Text(
                    formatRupiah(item.totalPrice),
                    style: const TextStyle(
                      color: AppColors.forest,
                      fontSize: 12,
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
  );

  Widget _priceLine(String label, int amount, {bool bold = false}) => Row(
    children: [
      Expanded(
        child: Text(
          label,
          style: TextStyle(
            fontWeight: bold ? FontWeight.w700 : null,
            color: AppColors.ink,
          ),
        ),
      ),
      Text(
        formatRupiah(amount),
        style: TextStyle(
          fontWeight: bold ? FontWeight.w800 : FontWeight.w500,
          fontSize: bold ? 17 : 14,
          color: AppColors.ink,
        ),
      ),
    ],
  );
}
