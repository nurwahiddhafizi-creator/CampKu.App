import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latihan_flutter/main.dart';
import 'package:latihan_flutter/models/camp_models.dart';
import 'package:latihan_flutter/screens/main_navigation_screen.dart';
import 'package:latihan_flutter/screens/mitra/mitra_scan_screen.dart';
import 'package:latihan_flutter/screens/order_status_screen.dart';
import 'package:latihan_flutter/screens/orders_screen.dart';

void main() {
  testWidgets('Campku smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const CampkuApp());
    expect(find.text('Campku Outdoor'), findsOneWidget);
  });

  test('DummyData completeOrder updates status and riwayat transaksi sukses', () {
    final activeBefore = DummyData.activeOrders.length;
    final completedBefore = DummyData.completedOrders.length;

    expect(activeBefore, greaterThan(0));

    final activeOrder = DummyData.activeOrders.first;
    final success = DummyData.completeOrder(activeOrder.id);

    expect(success, isTrue);
    expect(DummyData.completedOrders.length, equals(completedBefore + 1));

    final completedOrder = DummyData.completedOrders.firstWhere((o) => o.id == activeOrder.id);
    expect(completedOrder.status, equals('Selesai'));
    expect(completedOrder.isDepositReturned, isTrue);
    expect(completedOrder.completedAt, isNotNull);
    expect(completedOrder.paymentMethod, contains('Lunas'));
  });

  testWidgets('OrdersScreen displays riwayat transaksi sukses on Selesai tab', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: OrdersScreen(initialTabIndex: 2),
      ),
    );

    await tester.pumpAndSettle();

    // Verify Selesai tab header with count
    expect(find.text('Selesai (${DummyData.completedOrders.length})'), findsOneWidget);
    // Verify completed transaction badges
    expect(find.text('Selesai (Transaksi Sukses)'), findsWidgets);
    expect(find.text('Bukti Transaksi'), findsWidgets);
  });

  testWidgets('Customer navigation correctly opens Pemesanan Selesai tab', (WidgetTester tester) async {
    UserSession.role = UserRole.customer;

    await tester.pumpWidget(
      const MaterialApp(
        home: MainNavigationScreen(initialIndex: 1, initialOrderTabIndex: 2),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Daftar Pemesanan & Sewa'), findsOneWidget);
    expect(find.text('Selesai (${DummyData.completedOrders.length})'), findsOneWidget);
    expect(find.text('Bukti Transaksi'), findsWidgets);
  });

  testWidgets('Mitra navigation correctly opens Transaksi Selesai tab', (WidgetTester tester) async {
    UserSession.role = UserRole.partner;

    await tester.pumpWidget(
      const MaterialApp(
        home: MainNavigationScreen(initialIndex: 1, initialOrderTabIndex: 2),
      ),
    );
    // Use pump instead of pumpAndSettle because MitraScanScreen has infinite animation
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Daftar Transaksi Toko & Sewa'), findsOneWidget);
    expect(find.text('Selesai (${DummyData.completedOrders.length})'), findsOneWidget);
    expect(find.text('Bukti Transaksi'), findsWidgets);

    // Reset back to customer
    UserSession.role = UserRole.customer;
  });

  testWidgets('OrderStatusScreen reads and displays order tracking timeline', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: OrderStatusScreen(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Pelacak Status Pemesanan'), findsOneWidget);
    expect(find.text('Pesanan Dibuat & Transaksi Sukses'), findsOneWidget);
    expect(find.textContaining('Pengembalian'), findsWidgets);
  });

  testWidgets('MitraScanScreen filters and displays completed transactions', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: MitraScanScreen(),
      ),
    );
    // Use pump instead of pumpAndSettle due to scanning laser infinite animation
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Scanner Barcode Mitra Kaparak'), findsOneWidget);
    expect(find.text('Selesai (${DummyData.completedOrders.length})'), findsOneWidget);

    // Tap filter Selesai
    await tester.tap(find.text('Selesai (${DummyData.completedOrders.length})'));
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('SELESAI'), findsWidgets);
    expect(find.text('Lihat Bukti'), findsWidgets);
  });

  testWidgets('Mitra status filter buttons and Customer order tracking reflect real-time updates', (WidgetTester tester) async {
    // 1. Check Mitra status filter buttons
    await tester.pumpWidget(
      const MaterialApp(
        home: MitraScanScreen(),
      ),
    );
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.textContaining('Pesanan Dibuat ('), findsOneWidget);
    expect(find.textContaining('Pesanan Disiapkan ('), findsOneWidget);
    expect(find.textContaining('Pesanan Siap Dijemput ('), findsOneWidget);

    // 2. Check Customer order screen status filter buttons
    await tester.pumpWidget(
      const MaterialApp(
        home: OrdersScreen(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Pesanan Dibuat'), findsOneWidget);
    expect(find.text('Pesanan Disiapkan'), findsOneWidget);
    expect(find.text('Pesanan Siap Dijemput'), findsOneWidget);
    expect(find.text('Pesanan Selesai'), findsOneWidget);

    // Filter by Pesanan Siap Dijemput
    await tester.tap(find.text('Pesanan Siap Dijemput'));
    await tester.pumpAndSettle();

    expect(find.text('CPK-202611-10'), findsOneWidget);
  });
}
