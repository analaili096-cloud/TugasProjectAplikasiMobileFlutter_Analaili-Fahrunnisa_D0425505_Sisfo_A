import 'package:material_ui/material_ui.dart' as material;
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/main.dart';
import 'package:flutter_application_1/screens/about_screen.dart';

void main() {
  testWidgets('about principles fit a narrow phone screen', (tester) async {
    tester.view.physicalSize = const material.Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const material.MaterialApp(home: material.Scaffold(body: AboutScreen())),
    );
    await tester.pump();

    expect(find.text('Filosofi'), findsOneWidget);
    expect(find.text('Visi'), findsOneWidget);
    expect(find.text('Misi'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('buyer and seller can choose their login role', (tester) async {
    tester.view.physicalSize = const material.Size(1200, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MatchaHouseApp());

    await tester.tap(find.text('Login').first);
    await tester.pump();
    expect(find.text('Masuk ke Matcha House'), findsOneWidget);
    expect(find.text('Pembeli'), findsOneWidget);
    expect(find.text('Penjual'), findsOneWidget);

    await tester.tap(find.text('Penjual').last);
    await tester.pump();

    final fields = find.byType(material.TextFormField);
    await tester.enterText(fields.at(0), 'seller@matchahouse.id');
    await tester.enterText(fields.at(1), '123456');
    await tester.tap(
      find.descendant(
        of: find.byType(material.AlertDialog),
        matching: find.widgetWithText(material.FilledButton, 'Masuk'),
      ),
    );
    await tester.pump();

    expect(find.text('Berhasil masuk sebagai Penjual'), findsOneWidget);
    expect(find.text('Beranda Penjual'), findsOneWidget);
    expect(find.text('Belum ada pesanan masuk'), findsOneWidget);
  });

  testWidgets('buyer login keeps the storefront view', (tester) async {
    tester.view.physicalSize = const material.Size(1200, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MatchaHouseApp());

    await tester.tap(find.text('Login').first);
    await tester.pump();
    final fields = find.byType(material.TextFormField);
    await tester.enterText(fields.at(0), 'buyer@matchahouse.id');
    await tester.enterText(fields.at(1), '123456');
    await tester.tap(
      find.descendant(
        of: find.byType(material.AlertDialog),
        matching: find.widgetWithText(material.FilledButton, 'Masuk'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Discover the\nMagic of Matcha'), findsOneWidget);
    expect(find.text('Beranda Penjual'), findsNothing);
  });

  testWidgets('mobile navigation keeps account actions available', (
    tester,
  ) async {
    tester.view.physicalSize = const material.Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MatchaHouseApp());

    expect(find.byType(material.NavigationBar), findsOneWidget);
    expect(find.byTooltip('Buka menu'), findsNothing);
    expect(find.text('Riwayat'), findsOneWidget);
    await tester.tap(find.text('Riwayat'));
    await tester.pumpAndSettle();
    expect(find.text('Belum ada riwayat pesanan'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.tap(find.text('Beranda').first);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Akun'));
    await tester.pumpAndSettle();
    expect(find.text('Masuk ke Matcha House'), findsOneWidget);

    await tester.tap(find.text('Penjual').last);
    await tester.pumpAndSettle();

    final fields = find.byType(material.TextFormField);
    await tester.enterText(fields.at(0), 'seller@matchahouse.id');
    await tester.enterText(fields.at(1), '123456');
    await tester.tap(
      find.descendant(
        of: find.byType(material.AlertDialog),
        matching: find.widgetWithText(material.FilledButton, 'Masuk'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(material.AlertDialog), findsNothing);
    expect(find.text('Berhasil masuk sebagai Pembeli'), findsNothing);
    expect(find.text('Berhasil masuk sebagai Penjual'), findsOneWidget);
    expect(find.text('Beranda Penjual'), findsOneWidget);

    expect(find.text('Riwayat'), findsOneWidget);
    await tester.tap(find.text('Riwayat'));
    await tester.pumpAndSettle();
    expect(find.text('Riwayat penjualan'), findsOneWidget);
    expect(find.text('Belum ada penjualan selesai'), findsOneWidget);
    await tester.tap(find.text('Beranda').first);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Akun'));
    await tester.pumpAndSettle();
    expect(find.text('Masuk sebagai Penjual'), findsOneWidget);
    expect(find.text('Keluar'), findsOneWidget);
    expect(find.text('Tentang'), findsNothing);
    await tester.tap(find.text('Tutup'));
    await tester.pumpAndSettle();

    expect(find.text('Jumlah produk'), findsOneWidget);
    expect(find.text('Pesanan masuk'), findsOneWidget);
  });

  testWidgets('product cards fit a narrow phone screen', (tester) async {
    tester.view.physicalSize = const material.Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MatchaHouseApp());
    await tester.tap(find.text('Shop Now'));
    await tester.pump(const Duration(milliseconds: 650));

    final addButton = find.byTooltip('Add to Cart').first;
    await tester.ensureVisible(addButton);
    await tester.pump(const Duration(milliseconds: 650));
    expect(tester.takeException(), isNull);
  });

  testWidgets('customer can add a product and open the cart', (tester) async {
    tester.view.physicalSize = const material.Size(1200, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MatchaHouseApp());
    expect(find.text('Discover the\nMagic of Matcha'), findsOneWidget);

    await tester.tap(find.text('Shop Now'));
    await tester.pump(const Duration(milliseconds: 650));

    final addButton = find.byTooltip('Add to Cart').first;
    await tester.ensureVisible(addButton);
    await tester.pump(const Duration(milliseconds: 650));
    await tester.tap(addButton);
    await tester.pump();
    expect(find.textContaining('berhasil ditambahkan'), findsOneWidget);

    await tester.tap(find.byTooltip('Keranjang belanja'));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump(const Duration(seconds: 5));
    expect(find.text('Keranjang belanja'), findsOneWidget);
    expect(find.text('Classic Matcha Latte'), findsWidgets);
    expect(find.text('MATCHA LATTE'), findsOneWidget);
    expect(
      find.text(
        'Matcha ceremonial grade dari Uji, Jepang berpadu dengan susu segar yang lembut.',
      ),
      findsOneWidget,
    );
    expect(find.text('Rp25.000'), findsWidgets);

    final checkoutButton = find.text('Lanjut Checkout');
    await tester.ensureVisible(checkoutButton);
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(checkoutButton);
    await tester.pump(const Duration(milliseconds: 300));
    final fields = find.byType(material.TextFormField);
    await tester.ensureVisible(fields.at(0));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.enterText(fields.at(0), 'Ayu Matcha');
    await tester.ensureVisible(fields.at(1));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.enterText(fields.at(1), '081234567890');
    await tester.ensureVisible(fields.at(2));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.enterText(fields.at(2), 'Jl. Melati No. 10, Jakarta');
    await tester.pump();

    expect(find.text('Classic Matcha Latte'), findsOneWidget);
    expect(find.text('Medium · Normal sugar · Normal Ice'), findsOneWidget);
    expect(find.text('4.9'), findsOneWidget);

    expect(find.text('Transfer bank'), findsNothing);

    await tester.tap(find.text('QRIS'));
    await tester.pump();
    expect(find.text('Pembayaran QRIS'), findsOneWidget);
    expect(find.textContaining('Pindai QR ini'), findsOneWidget);
    expect(find.byType(material.Image), findsNWidgets(2));
    expect(
      tester
          .widget<material.FilledButton>(
            find.widgetWithText(material.FilledButton, 'Buat Pesanan'),
          )
          .onPressed,
      isNotNull,
    );

    await tester.tap(find.text('Cash on delivery'));
    await tester.pump();
    final placeOrder = find.text('Buat Pesanan');
    await tester.ensureVisible(placeOrder);
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(placeOrder);
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Pesanan berhasil dibuat!'), findsOneWidget);

    await tester.tap(find.text('Lihat riwayat pesanan'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Riwayat pesanan'), findsOneWidget);
    expect(find.text('Menunggu verifikasi'), findsOneWidget);
    await tester.tap(find.text('Beranda').first);
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Discover the\nMagic of Matcha'), findsOneWidget);

    await tester.tap(find.text('Login').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Penjual').last);
    await tester.pumpAndSettle();
    final loginFields = find.byType(material.TextFormField);
    await tester.enterText(loginFields.at(0), 'seller@matchahouse.id');
    await tester.enterText(loginFields.at(1), '123456');
    await tester.tap(
      find.descendant(
        of: find.byType(material.AlertDialog),
        matching: find.widgetWithText(material.FilledButton, 'Masuk'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Jumlah produk'), findsOneWidget);
    expect(find.text('Ayu Matcha'), findsOneWidget);
    expect(find.textContaining('Classic Matcha Latte ×1'), findsOneWidget);
    await tester.tap(find.text('Perlu verifikasi (1)'));
    await tester.pumpAndSettle();
    expect(find.text('Verifikasi pesanan'), findsOneWidget);

    await tester.tap(find.text('Verifikasi pesanan'));
    await tester.pumpAndSettle();
    expect(find.text('Verifikasi pesanan'), findsNothing);
    await tester.tap(find.text('Terverifikasi (1)'));
    await tester.pumpAndSettle();
    expect(find.text('Tandai dikirim'), findsOneWidget);

    await tester.tap(find.text('Tandai dikirim'));
    await tester.pumpAndSettle();
    expect(find.text('Tandai selesai'), findsOneWidget);

    await tester.tap(find.text('Tandai selesai'));
    await tester.pumpAndSettle();
    expect(find.text('Selesai'), findsOneWidget);

    await tester.tap(find.text('Riwayat penjualan'));
    await tester.pumpAndSettle();
    expect(
      find.text('Pesanan pelanggan yang sudah selesai diantar.'),
      findsOneWidget,
    );
    expect(find.textContaining('Classic Matcha Latte ×1'), findsOneWidget);
    await tester.tap(find.text('Pesanan & Produk'));
    await tester.pumpAndSettle();

    expect(find.text('Ayu Matcha'), findsOneWidget);
    expect(find.text('Pembayaran: Cash on delivery'), findsOneWidget);

    await tester.tap(find.text('Perlu verifikasi (0)'));
    await tester.pumpAndSettle();
    expect(
      find.text('Tidak ada pesanan yang perlu diverifikasi'),
      findsOneWidget,
    );

    await tester.tap(find.byTooltip('Akun'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Keluar'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Login').first);
    await tester.pumpAndSettle();
    final buyerFields = find.byType(material.TextFormField);
    await tester.enterText(buyerFields.at(0), 'buyer@matchahouse.id');
    await tester.enterText(buyerFields.at(1), '123456');
    await tester.tap(
      find.descendant(
        of: find.byType(material.AlertDialog),
        matching: find.widgetWithText(material.FilledButton, 'Masuk'),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Riwayat').first);
    await tester.pumpAndSettle();
    expect(find.text('Riwayat pesanan'), findsOneWidget);
    expect(find.text('Selesai'), findsOneWidget);
    expect(find.text('Pembayaran: Bayar di tempat (COD)'), findsOneWidget);
  });
}
