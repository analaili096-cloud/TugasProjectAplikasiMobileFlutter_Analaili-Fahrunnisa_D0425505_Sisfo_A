import 'package:material_ui/material_ui.dart';

import '../models/product.dart';
import '../models/store_order.dart';
import '../theme/app_theme.dart';

enum _OrderFilter { all, pending, verified }

class SellerDashboardScreen extends StatefulWidget {
  const SellerDashboardScreen({
    super.key,
    required this.products,
    required this.orders,
    required this.onVerifyOrder,
    required this.onDeliveryStatusChanged,
  });

  final List<Product> products;
  final List<StoreOrder> orders;
  final ValueChanged<String> onVerifyOrder;
  final void Function(String orderId, OrderDeliveryStatus status)
  onDeliveryStatusChanged;

  @override
  State<SellerDashboardScreen> createState() => _SellerDashboardScreenState();
}

class _SellerDashboardScreenState extends State<SellerDashboardScreen> {
  _OrderFilter _filter = _OrderFilter.all;

  int get _pendingCount =>
      widget.orders.where((order) => !order.isVerified).length;

  int get _verifiedCount =>
      widget.orders.where((order) => order.isVerified).length;

  List<StoreOrder> get _visibleOrders => switch (_filter) {
    _OrderFilter.all => widget.orders,
    _OrderFilter.pending =>
      widget.orders.where((order) => !order.isVerified).toList(),
    _OrderFilter.verified =>
      widget.orders.where((order) => order.isVerified).toList(),
  };

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _dashboardHeader(),
                const SizedBox(height: 18),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final cards = [
                      _summaryCard(
                        icon: Icons.inventory_2_outlined,
                        title: 'Jumlah produk',
                        value: '${widget.products.length}',
                        detail: 'Produk di katalog',
                      ),
                      _summaryCard(
                        icon: Icons.receipt_long_outlined,
                        title: 'Pesanan masuk',
                        value: '${widget.orders.length}',
                        detail: 'Semua status',
                      ),
                      _summaryCard(
                        icon: Icons.pending_actions_outlined,
                        title: 'Perlu verifikasi',
                        value: '$_pendingCount',
                        detail: 'Menunggu tindakan',
                      ),
                    ];
                    if (constraints.maxWidth < 680) {
                      return Column(
                        children: [
                          for (
                            var index = 0;
                            index < cards.length;
                            index++
                          ) ...[
                            cards[index],
                            if (index < cards.length - 1)
                              const SizedBox(height: 10),
                          ],
                        ],
                      );
                    }
                    return Row(
                      children: [
                        for (var index = 0; index < cards.length; index++) ...[
                          Expanded(child: cards[index]),
                          if (index < cards.length - 1)
                            const SizedBox(width: 12),
                        ],
                      ],
                    );
                  },
                ),
                const SizedBox(height: 24),
                const Text(
                  'Pesanan Masuk',
                  style: TextStyle(
                    color: AppColors.ink,
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _filterChip(
                      label: 'Semua (${widget.orders.length})',
                      filter: _OrderFilter.all,
                    ),
                    _filterChip(
                      label: 'Perlu verifikasi ($_pendingCount)',
                      filter: _OrderFilter.pending,
                    ),
                    _filterChip(
                      label: 'Terverifikasi ($_verifiedCount)',
                      filter: _OrderFilter.verified,
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                if (_visibleOrders.isEmpty)
                  _emptyOrders()
                else
                  for (final order in _visibleOrders) ...[
                    _orderCard(order),
                    const SizedBox(height: 12),
                  ],
                const SizedBox(height: 4),
                const Text(
                  'Data pesanan tersimpan sementara selama aplikasi berjalan.',
                  style: TextStyle(color: AppColors.muted, fontSize: 12),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _dashboardHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.forest,
        borderRadius: BorderRadius.circular(22),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'PANEL PENJUAL',
            style: TextStyle(
              color: AppColors.sage,
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 2,
            ),
          ),
          SizedBox(height: 7),
          Text(
            'Beranda Penjual',
            style: TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.w800,
            ),
          ),
          SizedBox(height: 4),
          Text(
            'Pantau pesanan dan verifikasi pesanan masuk.',
            style: TextStyle(color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget _filterChip({required String label, required _OrderFilter filter}) {
    return ChoiceChip(
      label: Text(label),
      selected: _filter == filter,
      onSelected: (_) => setState(() => _filter = filter),
      selectedColor: AppColors.sage,
      labelStyle: TextStyle(
        color: _filter == filter ? AppColors.forest : AppColors.muted,
        fontWeight: _filter == filter ? FontWeight.w700 : FontWeight.w500,
      ),
      side: BorderSide(
        color: _filter == filter ? AppColors.matcha : AppColors.sage,
      ),
    );
  }

  Widget _summaryCard({
    required IconData icon,
    required String title,
    required String value,
    required String detail,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.paper,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.sage),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: AppColors.sage.withValues(alpha: .55),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(icon, color: AppColors.forest),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: AppColors.muted)),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    color: AppColors.ink,
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(detail, style: const TextStyle(fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _emptyOrders() {
    final message = switch (_filter) {
      _OrderFilter.all => 'Belum ada pesanan masuk',
      _OrderFilter.pending => 'Tidak ada pesanan yang perlu diverifikasi',
      _OrderFilter.verified => 'Belum ada pesanan terverifikasi',
    };

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.paper,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.sage),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.receipt_long_outlined,
            color: AppColors.matcha,
            size: 34,
          ),
          const SizedBox(height: 10),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.ink,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Pesanan pembeli akan muncul di sini.',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _orderCard(StoreOrder order) {
    final shortId = order.id.length > 6
        ? order.id.substring(order.id.length - 6)
        : order.id;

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
                    color: AppColors.ink,
                    fontWeight: FontWeight.w800,
                    fontSize: 16,
                  ),
                ),
              ),
              _statusBadge(order.deliveryStatus),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            order.customerName,
            style: const TextStyle(
              color: AppColors.ink,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text('WhatsApp: ${order.phone}'),
          Text('Alamat: ${order.address}'),
          Text(
            order.paymentMethod == 'QRIS'
                ? 'Pembayaran: QRIS (${order.isVerified ? 'terverifikasi' : 'menunggu verifikasi'})'
                : 'Pembayaran: Cash on delivery',
          ),
          const Divider(height: 24),
          for (final item in order.items)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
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
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          const Divider(height: 20),
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Total pembayaran',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
              Text(
                formatRupiah(order.total),
                style: const TextStyle(
                  color: AppColors.forest,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          if (!order.isVerified) ...[
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () => widget.onVerifyOrder(order.id),
                icon: const Icon(Icons.verified_outlined),
                label: const Text('Verifikasi pesanan'),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.forest,
                  padding: const EdgeInsets.all(14),
                ),
              ),
            ),
          ] else if (order.deliveryStatus ==
              OrderDeliveryStatus.processing) ...[
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () => widget.onDeliveryStatusChanged(
                  order.id,
                  OrderDeliveryStatus.shipped,
                ),
                icon: const Icon(Icons.local_shipping_outlined),
                label: const Text('Tandai dikirim'),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.forest,
                  padding: const EdgeInsets.all(14),
                ),
              ),
            ),
          ] else if (order.deliveryStatus == OrderDeliveryStatus.shipped) ...[
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () => widget.onDeliveryStatusChanged(
                  order.id,
                  OrderDeliveryStatus.delivered,
                ),
                icon: const Icon(Icons.task_alt_rounded),
                label: const Text('Tandai selesai'),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.forest,
                  padding: const EdgeInsets.all(14),
                ),
              ),
            ),
          ],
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
        style: const TextStyle(
          color: AppColors.forest,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
