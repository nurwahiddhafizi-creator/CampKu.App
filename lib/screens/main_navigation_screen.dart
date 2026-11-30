import 'package:flutter/material.dart';

import '../models/camp_models.dart';
import '../theme/app_colors.dart';
import 'dashboard_screen.dart';
import 'orders_screen.dart';
import 'tools_screen.dart';
import 'account_screen.dart';
import 'mitra/mitra_scan_screen.dart';
import 'order_status_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  final int initialIndex;
  final int initialOrderTabIndex;

  const MainNavigationScreen({
    super.key,
    this.initialIndex = 0,
    this.initialOrderTabIndex = 0,
  });

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  late int _currentIndex;
  late int _orderTabIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _orderTabIndex = widget.initialOrderTabIndex;
  }

  @override
  void didUpdateWidget(covariant MainNavigationScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialIndex != oldWidget.initialIndex ||
        widget.initialOrderTabIndex != oldWidget.initialOrderTabIndex) {
      setState(() {
        _currentIndex = widget.initialIndex;
        _orderTabIndex = widget.initialOrderTabIndex;
      });
    }
  }

  void _onTabSelected(int index, {int orderTabIndex = 0}) {
    setState(() {
      _currentIndex = index;
      _orderTabIndex = orderTabIndex;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isMitra = UserSession.isPartner;

    return ValueListenableBuilder<int>(
      valueListenable: DummyData.ordersNotifier,
      builder: (context, _, __) {
        final List<Widget> pages = [
          DashboardScreen(onNavigateToTab: (idx) => _onTabSelected(idx)),
          OrdersScreen(initialTabIndex: _orderTabIndex),
          isMitra ? const MitraScanScreen() : const OrderStatusScreen(),
          const AccountScreen(),
        ];

        return Scaffold(
          body: IndexedStack(index: _currentIndex, children: pages),
          bottomNavigationBar: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.06),
                  blurRadius: 10,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: BottomNavigationBar(
              currentIndex: _currentIndex,
              onTap: (idx) => _onTabSelected(idx),
              type: BottomNavigationBarType.fixed,
              backgroundColor: Colors.white,
              selectedItemColor: isMitra ? Colors.black87 : AppColors.primary,
              unselectedItemColor: AppColors.textSecondary.withValues(alpha: 0.6),
              selectedLabelStyle: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
              unselectedLabelStyle: const TextStyle(fontSize: 11),
              elevation: 0,
              items: [
                BottomNavigationBarItem(
                  icon: const Icon(Icons.forest_outlined),
                  activeIcon: Icon(
                    Icons.forest,
                    color: isMitra ? Colors.black87 : AppColors.primary,
                  ),
                  label: 'Dashboard',
                ),
                BottomNavigationBarItem(
                  icon: Badge(
                    isLabelVisible: DummyData.activeOrders.isNotEmpty,
                    label: Text('${DummyData.activeOrders.length}'),
                    backgroundColor: isMitra ? Colors.amber.shade800 : AppColors.primary,
                    child: const Icon(Icons.receipt_long_outlined),
                  ),
                  activeIcon: Badge(
                    isLabelVisible: DummyData.activeOrders.isNotEmpty,
                    label: Text('${DummyData.activeOrders.length}'),
                    backgroundColor: isMitra ? Colors.amber.shade800 : AppColors.primary,
                    child: Icon(
                      Icons.receipt_long,
                      color: isMitra ? Colors.black87 : AppColors.primary,
                    ),
                  ),
                  label: isMitra ? 'Transaksi' : 'Pemesanan',
                ),
                if (isMitra)
                  BottomNavigationBarItem(
                    icon: Badge(
                      isLabelVisible: DummyData.activeOrders.isNotEmpty,
                      label: Text('${DummyData.activeOrders.length}'),
                      backgroundColor: Colors.amber.shade800,
                      child: const Icon(Icons.qr_code_scanner_outlined),
                    ),
                    activeIcon: Badge(
                      isLabelVisible: DummyData.activeOrders.isNotEmpty,
                      label: Text('${DummyData.activeOrders.length}'),
                      backgroundColor: Colors.amber.shade800,
                      child: const Icon(Icons.qr_code_scanner, color: Colors.amber),
                    ),
                    label: 'Scan Barcode',
                  )
                else
                  const BottomNavigationBarItem(
                    icon: Icon(Icons.info_outline),
                    activeIcon: Icon(Icons.info, color: AppColors.primary),
                    label: 'Status',
                  ),
                BottomNavigationBarItem(
                  icon: const Icon(Icons.person_outline),
                  activeIcon: Icon(
                    Icons.person,
                    color: isMitra ? Colors.black87 : AppColors.primary,
                  ),
                  label: isMitra ? 'Akun Mitra' : 'Akun',
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
