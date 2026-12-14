import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class MatchaNavbar extends StatefulWidget {
  const MatchaNavbar({
    super.key,
    required this.activePage,
    required this.cartCount,
    required this.loggedInRole,
    required this.mobile,
    required this.onNavigate,
    required this.onLogin,
    required this.onLogout,
  });

  final String activePage;
  final int cartCount;
  final String? loggedInRole;
  final bool mobile;
  final ValueChanged<String> onNavigate;
  final void Function(String role, String email) onLogin;
  final VoidCallback onLogout;

  @override
  State<MatchaNavbar> createState() => _MatchaNavbarState();
}

class _MatchaNavbarState extends State<MatchaNavbar> {
  bool _menuOpen = false;

  void _navigate(String page) {
    setState(() => _menuOpen = false);
    widget.onNavigate(page);
  }

  @override
  Widget build(BuildContext context) {
    final navbar = widget;
    return Container(
      color: AppColors.cream,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 13),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1240),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final compact = constraints.maxWidth < 900;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      InkWell(
                        onTap: () => navbar.onNavigate('home'),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 38,
                              height: 38,
                              decoration: BoxDecoration(
                                color: AppColors.forest,
                                borderRadius: BorderRadius.circular(13),
                              ),
                              child: const Icon(
                                Icons.spa_rounded,
                                color: Colors.white,
                                size: 22,
                              ),
                            ),
                            const SizedBox(width: 10),
                            const Text(
                              'MATCHA HOUSE',
                              style: TextStyle(
                                color: AppColors.forest,
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      if (compact && !navbar.mobile)
                        IconButton.filledTonal(
                          tooltip: _menuOpen ? 'Tutup menu' : 'Buka menu',
                          onPressed: () {
                            setState(() => _menuOpen = !_menuOpen);
                          },
                          icon: Icon(
                            _menuOpen
                                ? Icons.close_rounded
                                : Icons.menu_rounded,
                          ),
                        )
                      else if (!compact) ...[
                        if (navbar.loggedInRole == 'penjual') ...[
                          _NavLink(
                            label: 'Pesanan & Produk',
                            selected: navbar.activePage == 'home',
                            onTap: () => navbar.onNavigate('home'),
                          ),
                          _NavLink(
                            label: 'Riwayat penjualan',
                            selected: navbar.activePage == 'seller-history',
                            onTap: () => navbar.onNavigate('seller-history'),
                          ),
                        ] else ...[
                          _NavLink(
                            label: 'Beranda',
                            selected: navbar.activePage == 'home',
                            onTap: () => navbar.onNavigate('home'),
                          ),
                          _NavLink(
                            label: 'Tentang',
                            selected: navbar.activePage == 'about',
                            onTap: () => navbar.onNavigate('about'),
                          ),
                          _NavLink(
                            label: 'Kontak',
                            selected: navbar.activePage == 'contact',
                            onTap: () => navbar.onNavigate('contact'),
                          ),
                          _NavLink(
                            label: 'Riwayat',
                            selected: navbar.activePage == 'orders',
                            onTap: () => navbar.onNavigate('orders'),
                          ),
                        ],
                      ],
                      if (!compact || navbar.loggedInRole != 'penjual') ...[
                        const SizedBox(width: 15),
                        if (navbar.loggedInRole != 'penjual')
                          IconButton(
                            onPressed: () => navbar.onNavigate('cart'),
                            tooltip: 'Keranjang belanja',
                            icon: Badge(
                              isLabelVisible: navbar.cartCount > 0,
                              label: Text('${navbar.cartCount}'),
                              child: const Icon(Icons.shopping_bag_outlined),
                            ),
                          ),
                      ],
                      if (!compact) ...[
                        const SizedBox(width: 8),
                        navbar.loggedInRole == null
                            ? FilledButton(
                                onPressed: () =>
                                    _showLoginDialog(context, navbar.onLogin),
                                style: FilledButton.styleFrom(
                                  backgroundColor: AppColors.forest,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 21,
                                    vertical: 15,
                                  ),
                                ),
                                child: const Text('Login'),
                              )
                            : PopupMenuButton<String>(
                                tooltip: 'Akun',
                                onSelected: (value) {
                                  if (value == 'logout') navbar.onLogout();
                                },
                                itemBuilder: (context) => [
                                  PopupMenuItem<String>(
                                    enabled: false,
                                    child: Text(
                                      navbar.loggedInRole == 'penjual'
                                          ? 'Penjual'
                                          : 'Pembeli',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                  const PopupMenuItem(
                                    value: 'logout',
                                    child: Text('Keluar'),
                                  ),
                                ],
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 12,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.sage.withValues(
                                      alpha: .55,
                                    ),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(
                                        Icons.person_outline,
                                        size: 18,
                                      ),
                                      const SizedBox(width: 7),
                                      Text(
                                        navbar.loggedInRole == 'penjual'
                                            ? 'Penjual'
                                            : 'Pembeli',
                                      ),
                                      const SizedBox(width: 4),
                                      const Icon(
                                        Icons.keyboard_arrow_down,
                                        size: 18,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                      ],
                    ],
                  ),
                  if (compact && !navbar.mobile && _menuOpen) ...[
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: AppColors.sage.withValues(alpha: .45),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          if (navbar.loggedInRole != null) ...[
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                              child: Text(
                                'Masuk sebagai ${navbar.loggedInRole == 'penjual' ? 'Penjual' : 'Pembeli'}',
                                style: const TextStyle(
                                  color: AppColors.muted,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            const Divider(height: 1),
                          ],
                          _mobileLink(
                            label: navbar.loggedInRole == 'penjual'
                                ? 'Pesanan dan Produk'
                                : 'Beranda',
                            selected: navbar.activePage == 'home',
                            onTap: () => _navigate('home'),
                          ),
                          if (navbar.loggedInRole != 'penjual') ...[
                            _mobileLink(
                              label: 'Tentang',
                              selected: navbar.activePage == 'about',
                              onTap: () => _navigate('about'),
                            ),
                            _mobileLink(
                              label: 'Kontak',
                              selected: navbar.activePage == 'contact',
                              onTap: () => _navigate('contact'),
                            ),
                            _mobileLink(
                              label: 'Riwayat pesanan',
                              selected: navbar.activePage == 'orders',
                              onTap: () => _navigate('orders'),
                            ),
                          ],
                          if (navbar.loggedInRole == 'penjual')
                            _mobileLink(
                              label: 'Riwayat penjualan',
                              selected: navbar.activePage == 'seller-history',
                              onTap: () => _navigate('seller-history'),
                            ),
                          const Divider(height: 1),
                          TextButton.icon(
                            onPressed: () {
                              setState(() => _menuOpen = false);
                              if (navbar.loggedInRole == null) {
                                _showLoginDialog(context, navbar.onLogin);
                              } else {
                                navbar.onLogout();
                              }
                            },
                            style: TextButton.styleFrom(
                              alignment: Alignment.centerLeft,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 14,
                              ),
                              foregroundColor: AppColors.forest,
                            ),
                            icon: Icon(
                              navbar.loggedInRole == null
                                  ? Icons.login_rounded
                                  : Icons.logout_rounded,
                            ),
                            label: Text(
                              navbar.loggedInRole == null ? 'Login' : 'Keluar',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class MatchaBottomNavigation extends StatelessWidget {
  const MatchaBottomNavigation({
    super.key,
    required this.activePage,
    required this.loggedInRole,
    required this.onNavigate,
    required this.onLogin,
    required this.onLogout,
  });

  final String activePage;
  final String? loggedInRole;
  final ValueChanged<String> onNavigate;
  final void Function(String role, String email) onLogin;
  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    final isSeller = loggedInRole == 'penjual';
    final pages = isSeller
        ? <String?>['home', 'seller-history', null]
        : <String?>['home', 'about', 'contact', 'orders', 'cart', null];
    final selectedIndex = isSeller
        ? activePage == 'seller-history'
              ? 1
              : 0
        : switch (activePage) {
            'about' => 1,
            'contact' => 2,
            'orders' => 3,
            'cart' || 'checkout' => 4,
            _ => 0,
          };
    final destinations = isSeller
        ? const [
            NavigationDestination(
              icon: Icon(Icons.storefront_outlined),
              selectedIcon: Icon(Icons.storefront_rounded),
              label: 'Beranda',
            ),
            NavigationDestination(
              icon: Icon(Icons.receipt_long_outlined),
              selectedIcon: Icon(Icons.receipt_long_rounded),
              label: 'Riwayat',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline_rounded),
              selectedIcon: Icon(Icons.person_rounded),
              label: 'Akun',
            ),
          ]
        : const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home_rounded),
              label: 'Beranda',
            ),
            NavigationDestination(
              icon: Icon(Icons.info_outline_rounded),
              selectedIcon: Icon(Icons.info_rounded),
              label: 'Tentang',
            ),
            NavigationDestination(
              icon: Icon(Icons.mail_outline_rounded),
              selectedIcon: Icon(Icons.mail_rounded),
              label: 'Kontak',
            ),
            NavigationDestination(
              icon: Icon(Icons.receipt_long_outlined),
              selectedIcon: Icon(Icons.receipt_long_rounded),
              label: 'Riwayat',
            ),
            NavigationDestination(
              icon: Icon(Icons.shopping_bag_outlined),
              selectedIcon: Icon(Icons.shopping_bag_rounded),
              label: 'Keranjang',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline_rounded),
              selectedIcon: Icon(Icons.person_rounded),
              label: 'Akun',
            ),
          ];

    return NavigationBar(
      selectedIndex: selectedIndex,
      onDestinationSelected: (index) {
        final page = pages[index];
        if (page != null) {
          onNavigate(page);
        } else if (loggedInRole == null) {
          _showLoginDialog(context, onLogin);
        } else {
          showDialog<void>(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('Akun'),
              content: Text(
                'Masuk sebagai ${loggedInRole == 'penjual' ? 'Penjual' : 'Pembeli'}',
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Tutup'),
                ),
                FilledButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    onLogout();
                  },
                  child: const Text('Keluar'),
                ),
              ],
            ),
          );
        }
      },
      destinations: destinations,
      backgroundColor: Colors.white,
      indicatorColor: AppColors.sage.withValues(alpha: .45),
      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
    );
  }
}

Widget _mobileLink({
  required String label,
  required bool selected,
  required VoidCallback onTap,
}) {
  return TextButton(
    onPressed: onTap,
    style: TextButton.styleFrom(
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      foregroundColor: AppColors.forest,
      backgroundColor: selected
          ? AppColors.sage.withValues(alpha: .35)
          : Colors.transparent,
    ),
    child: Text(
      label,
      style: TextStyle(fontWeight: selected ? FontWeight.w700 : null),
    ),
  );
}

Future<void> _showLoginDialog(
  BuildContext context,
  void Function(String role, String email) onLogin,
) async {
  final result = await showDialog<({String role, String email})>(
    context: context,
    builder: (_) => const _LoginDialog(),
  );
  if (result != null) onLogin(result.role, result.email);
}

class _LoginDialog extends StatefulWidget {
  const _LoginDialog();

  @override
  State<_LoginDialog> createState() => _LoginDialogState();
}

class _LoginDialogState extends State<_LoginDialog> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  String _role = 'pembeli';
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      Navigator.of(context)
          .pop((role: _role, email: _emailController.text.trim()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Masuk ke Matcha House'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Masuk sebagai',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 10),
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(
                    value: 'pembeli',
                    label: Text('Pembeli'),
                    icon: Icon(Icons.shopping_bag_outlined),
                  ),
                  ButtonSegment(
                    value: 'penjual',
                    label: Text('Penjual'),
                    icon: Icon(Icons.storefront_outlined),
                  ),
                ],
                selected: {_role},
                onSelectionChanged: (selected) {
                  setState(() => _role = selected.first);
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(labelText: 'Alamat email'),
                validator: (value) {
                  if (value == null ||
                      !RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(value.trim())) {
                    return 'Masukkan alamat email yang valid';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _passwordController,
                obscureText: _obscurePassword,
                decoration: InputDecoration(
                  labelText: 'Kata sandi',
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() => _obscurePassword = !_obscurePassword);
                    },
                    tooltip: _obscurePassword
                        ? 'Tampilkan kata sandi'
                        : 'Sembunyikan kata sandi',
                    icon: Icon(
                      _obscurePassword
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                    ),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.length < 6) {
                    return 'Kata sandi minimal 6 karakter';
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Batal'),
        ),
        FilledButton(onPressed: _submit, child: const Text('Masuk')),
      ],
    );
  }
}

class _NavLink extends StatelessWidget {
  const _NavLink({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onTap,
      style: TextButton.styleFrom(
        foregroundColor: selected ? AppColors.forest : AppColors.muted,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      ),
      child: Text(
        label,
        style: TextStyle(fontWeight: selected ? FontWeight.w700 : null),
      ),
    );
  }
}
