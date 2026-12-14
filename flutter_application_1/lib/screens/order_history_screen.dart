import 'package:material_ui/material_ui.dart';

import '../models/store_order.dart';
import '../theme/app_theme.dart';

class OrderHistoryScreen extends StatelessWidget {
  const OrderHistoryScreen({
    super.key,
    required this.orders,
    required this.onBrowseMenu,
    this.title = 'Riwayat pesanan',
    this.subtitle = 'Pantau status pembayaran dan pengantaran pesananmu.',
    this.emptyTitle = 'Belum ada riwayat pesanan',
    this.emptyDescription = 'Pesanan yang kamu buat akan muncul di sini.',
    this.emptyActionLabel = 'Jelajahi menu',
  });

  final List<StoreOrder> orders;
  final VoidCallback onBrowseMenu;
  final String title;
  final String subtitle;
  final String emptyTitle;
  final String emptyDescription;
  final String emptyActionLabel;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.headlineMedium
                      ?.copyWith(fontSize: 32),
                ),
                const SizedBox(height: 8),
                Text(subtitle, style: const TextStyle(color: AppColors.muted)),
                const SizedBox(height: 4),
                const Text(
                  'Riwayat tersedia selama aplikasi ini berjalan.',
                  style: TextStyle(color: AppColors.muted, fontSize: 12),
                ),
                const SizedBox(height: 20),
                if (orders.isEmpty)
                  _emptyState()
                else
                  for (final order in orders) ...[
                    _orderCard(order),
                    const SizedBox(height: 14),
                  ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _emptyState() => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(28),
    decoration: BoxDecoration(
      color: AppColors.paper,
      borderRadius: BorderRadius.circular(22),
      border: Border.all(color: AppColors.sage),
    ),
    child: Column(
      children: [
        const Icon(
          Icons.receipt_long_outlined,
          size: 44,
          color: AppColors.matcha,
        ),
        const SizedBox(height: 10),
        Text(
          emptyTitle,
          textAlign: TextAlign.center,
          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 17),
        ),
        const SizedBox(height: 6),
        Text(emptyDescription, textAlign: TextAlign.center),
        const SizedBox(height: 16),
        FilledButton(onPressed: onBrowseMenu, child: Text(emptyActionLabel)),
      ],
    ),
  );

  Widget _orderCard(StoreOrder order) {
    final shortId = order.id.length > 6
        ? order.id.substring(order.id.length - 6)
        : order.id;
    final date = order.createdAt.toLocal();
    final dateLabel =
        '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/${date.year}';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.paper,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.sage),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Pesanan #$shortId',
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 16,
                  ),
                ),
              ),
              _statusBadge(order.deliveryStatus),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            dateLabel,
            style: const TextStyle(color: AppColors.muted, fontSize: 12),
          ),
          const Divider(height: 22),
          for (final item in order.items)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      '${item.productName} ×${item.quantity}\n'
                      '${item.size} · ${item.sugar} sugar · ${item.ice}',
                      style: const TextStyle(fontSize: 12, height: 1.5),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    formatRupiah(item.totalPrice),
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          const Divider(height: 18),
          _priceLine('Total pesanan', order.total, bold: true),
          const SizedBox(height: 14),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.sage.withValues(alpha: .28),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Informasi pengantaran',
                  style: TextStyle(
                    color: AppColors.forest,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                Text(_deliveryMessage(order.deliveryStatus)),
                if (order.deliveryStatus !=
                    OrderDeliveryStatus.awaitingSeller) ...[
                  const SizedBox(height: 8),
                  Text('Alamat: ${order.address}'),
                ],
              ],
            ),
          ),
          const SizedBox(height: 10),
          Text(
            order.paymentMethod == 'QRIS'
                ? 'Pembayaran QRIS: ${order.isVerified ? 'terverifikasi penjual' : 'menunggu verifikasi penjual'}'
                : 'Pembayaran: Bayar di tempat (COD)',
            style: const TextStyle(color: AppColors.muted, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _statusBadge(OrderDeliveryStatus status) {
    final (label, color) = switch (status) {
      OrderDeliveryStatus.awaitingSeller => (
        'Menunggu verifikasi',
        const Color(0xFFFFE9CF),
      ),
      OrderDeliveryStatus.processing => ('Diproses', AppColors.sage),
      OrderDeliveryStatus.shipped => (
        'Sedang dikirim',
        const Color(0xFFDCEBFA),
      ),
      OrderDeliveryStatus.delivered => ('Selesai', const Color(0xFFDDF0E4)),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        label,
        style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
      ),
    );
  }

  String _deliveryMessage(OrderDeliveryStatus status) => switch (status) {
    OrderDeliveryStatus.awaitingSeller => 'Pesanan menunggu verifikasi penjual. Informasi pengantaran akan muncul setelah pesanan dikonfirmasi.',
    OrderDeliveryStatus.processing => 'Pesanan sedang disiapkan. Penjual akan memperbarui status saat pesanan mulai dikirim.',
    OrderDeliveryStatus.shipped => 'Pesanan sedang dalam pengantaran.',
    OrderDeliveryStatus.delivered => 'Pesanan telah selesai diantarkan.',
  };

  Widget _priceLine(String label, int amount, {bool bold = false}) => Row(
    children: [
      Expanded(
        child: Text(
          label,
          style: TextStyle(fontWeight: bold ? FontWeight.w700 : null),
        ),
      ),
      Text(
        formatRupiah(amount),
        style: TextStyle(
          color: AppColors.forest,
          fontWeight: bold ? FontWeight.w800 : FontWeight.w500,
        ),
      ),
    ],
  );
}
