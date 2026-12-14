import 'package:material_ui/material_ui.dart';

import 'data/product_data.dart';
import 'models/cart_item.dart';
import 'models/product.dart';
import 'models/store_order.dart';
import 'screens/about_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/checkout_screen.dart';
import 'screens/contact_screen.dart';
import 'screens/detail_screen.dart';
import 'screens/home_screen.dart';
import 'screens/order_history_screen.dart';
import 'screens/seller_dashboard_screen.dart';
import 'theme/app_theme.dart';
import 'widgets/navbar.dart';

void main() {
  runApp(const MatchaHouseApp());
}

class MatchaHouseApp extends StatefulWidget {
  const MatchaHouseApp({super.key});

  @override
  State<MatchaHouseApp> createState() => _MatchaHouseAppState();
}

class _MatchaHouseAppState extends State<MatchaHouseApp> {
  String _page = 'home';
  String _previousPage = 'home';
  Product? _selectedProduct;
  final _messengerKey = GlobalKey<ScaffoldMessengerState>();
  final List<CartItem> _cart = [];
  final List<StoreOrder> _orders = [];
  final Set<String> _favorites = {};
  String? _loggedInRole;

  void _login(String role, String email) {
    setState(() {
      _loggedInRole = role;
      _page = 'home';
      _selectedProduct = null;
    });
    final messenger = _messengerKey.currentState;
    if (messenger == null) return;
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            'Berhasil masuk sebagai ${role == 'penjual' ? 'Penjual' : 'Pembeli'}',
          ),
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppColors.forest,
        ),
      );
  }

  void _logout() {
    setState(() {
      _loggedInRole = null;
      _page = 'home';
      _selectedProduct = null;
    });
  }

  int get _cartCount => _cart.fold(0, (total, item) => total + item.quantity);

  void _navigate(String page) {
    _messengerKey.currentState?.hideCurrentSnackBar();
    setState(() {
      _page = page;
      if (page != 'detail') _selectedProduct = null;
    });
  }

  void _showProduct(Product product) {
    setState(() {
      _previousPage = _page;
      _selectedProduct = product;
      _page = 'detail';
    });
  }

  void _addToCart(
    Product product, {
    String? size,
    int? quantity,
    String? sugar,
    String? ice,
  }) {
    final selectedSize = size ?? 'Medium';
    final selectedSugar = sugar ?? 'Normal';
    final selectedIce = ice ?? 'Normal Ice';
    final selectedQuantity = quantity ?? 1;
    final existingIndex = _cart.indexWhere(
      (item) =>
          item.product.id == product.id &&
          item.size == selectedSize &&
          item.sugar == selectedSugar &&
          item.ice == selectedIce,
    );
    setState(() {
      if (existingIndex >= 0) {
        _cart[existingIndex].quantity += selectedQuantity;
      } else {
        _cart.add(
          CartItem(
            product: product,
            size: selectedSize,
            quantity: selectedQuantity,
            sugar: selectedSugar,
            ice: selectedIce,
          ),
        );
      }
    });
    final messenger = _messengerKey.currentState;
    if (messenger == null) {
      throw StateError('ScaffoldMessenger is not ready to display feedback.');
    }
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('${product.name} berhasil ditambahkan ke keranjang'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppColors.forest,
          action: SnackBarAction(
            label: 'Lihat',
            textColor: Colors.white,
            onPressed: () => _navigate('cart'),
          ),
        ),
      );
  }

  void _toggleFavorite(Product product) {
    setState(() {
      if (!_favorites.add(product.id)) _favorites.remove(product.id);
    });
  }

  void _placeOrder(StoreOrder order) {
    setState(() {
      _orders.insert(0, order);
      _cart.clear();
      _page = 'orders';
    });
  }

  void _verifyOrder(String orderId) {
    final orderIndex = _orders.indexWhere((order) => order.id == orderId);
    if (orderIndex < 0) {
      throw StateError('Order $orderId was not found.');
    }
    if (_orders[orderIndex].isVerified) return;
    setState(() {
      _orders[orderIndex] = _orders[orderIndex].copyWith(
        isVerified: true,
        deliveryStatus: OrderDeliveryStatus.processing,
      );
    });
  }

  void _updateDeliveryStatus(String orderId, OrderDeliveryStatus status) {
    final orderIndex = _orders.indexWhere((order) => order.id == orderId);
    if (orderIndex < 0) {
      throw StateError('Order $orderId was not found.');
    }
    final currentStatus = _orders[orderIndex].deliveryStatus;
    final expectedStatus = switch (currentStatus) {
      OrderDeliveryStatus.processing => OrderDeliveryStatus.shipped,
      OrderDeliveryStatus.shipped => OrderDeliveryStatus.delivered,
      _ => null,
    };
    if (status != expectedStatus) {
      throw StateError(
        'Cannot change delivery status from $currentStatus to $status.',
      );
    }
    setState(() {
      _orders[orderIndex] = _orders[orderIndex].copyWith(
        deliveryStatus: status,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MATCHA HOUSE',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      scaffoldMessengerKey: _messengerKey,
      home: LayoutBuilder(
        builder: (context, constraints) {
          final mobile = constraints.maxWidth < 600;
          return Scaffold(
            backgroundColor: AppColors.cream,
            body: SafeArea(
              child: Column(
                children: [
                  MatchaNavbar(
                    activePage: _page,
                    cartCount: _cartCount,
                    loggedInRole: _loggedInRole,
                    mobile: mobile,
                    onNavigate: _navigate,
                    onLogin: _login,
                    onLogout: _logout,
                  ),
                  Expanded(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 260),
                      child: _buildPage(),
                    ),
                  ),
                ],
              ),
            ),
            bottomNavigationBar: mobile
                ? SafeArea(
                    top: false,
                    child: MatchaBottomNavigation(
                      activePage: _page,
                      loggedInRole: _loggedInRole,
                      onNavigate: _navigate,
                      onLogin: _login,
                      onLogout: _logout,
                    ),
                  )
                : null,
          );
        },
      ),
    );
  }

  Widget _buildPage() {
    switch (_page) {
      case 'home':
        return _loggedInRole == 'penjual'
            ? SellerDashboardScreen(
                key: const ValueKey('seller'),
                products: products,
                orders: _orders,
                onVerifyOrder: _verifyOrder,
                onDeliveryStatusChanged: _updateDeliveryStatus,
              )
            : _home();
      case 'about':
        return const AboutScreen(key: ValueKey('about'));
      case 'contact':
        return const ContactScreen(key: ValueKey('contact'));
      case 'orders':
        return OrderHistoryScreen(
          key: const ValueKey('orders'),
          orders: _orders,
          onBrowseMenu: () => _navigate('home'),
        );
      case 'seller-history':
        return OrderHistoryScreen(
          key: const ValueKey('seller-history'),
          orders: _orders
              .where(
                (order) =>
                    order.deliveryStatus == OrderDeliveryStatus.delivered,
              )
              .toList(),
          title: 'Riwayat penjualan',
          subtitle: 'Pesanan pelanggan yang sudah selesai diantar.',
          emptyTitle: 'Belum ada penjualan selesai',
          emptyDescription:
              'Pesanan yang sudah selesai diantar akan muncul di sini.',
          emptyActionLabel: 'Kembali ke beranda',
          onBrowseMenu: () => _navigate('home'),
        );
      case 'detail':
        final product = _selectedProduct;
        if (product == null) return _home();
        return DetailScreen(
          key: ValueKey('detail-${product.id}'),
          product: product,
          onBack: () => _navigate(_previousPage),
          onAddToCart: _addToCart,
        );
      case 'cart':
        return CartScreen(
          key: const ValueKey('cart'),
          items: _cart,
          onBack: () => _navigate('home'),
          onCheckout: () => _navigate('checkout'),
          onQuantityChanged: (item, change) {
            setState(() {
              item.quantity += change;
              if (item.quantity <= 0) _cart.remove(item);
            });
          },
          onRemove: (item) => setState(() => _cart.remove(item)),
        );
      case 'checkout':
        return CheckoutScreen(
          key: const ValueKey('checkout'),
          items: _cart,
          onBack: () => _navigate('cart'),
          onOrderPlaced: _placeOrder,
        );
      default:
        return _home();
    }
  }

  Widget _home() => HomeScreen(
    key: const ValueKey('home'),
    products: products,
    favorites: _favorites,
    cartCount: _cartCount,
    onProductTap: _showProduct,
    onAddToCart: _addToCart,
    onFavoriteTap: _toggleFavorite,
    onCartTap: () => _navigate('cart'),
    onAboutTap: () => _navigate('about'),
    onContactTap: () => _navigate('contact'),
  );
}
