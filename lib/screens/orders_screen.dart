import 'package:flutter/material.dart';

import '../models/camp_models.dart';
import '../theme/app_colors.dart';
import 'checkout_payment_screen.dart';
import 'order_status_screen.dart';

class OrdersScreen extends StatefulWidget {
  final int initialTabIndex;

  const OrdersScreen({super.key, this.initialTabIndex = 0});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _selectedStatusFilter = 'Semua';

  @override
  void initState() {
    super.initState();
    final validIndex = widget.initialTabIndex.clamp(0, 2);
    _tabController = TabController(length: 3, vsync: this, initialIndex: validIndex);
    DummyData.ordersNotifier.addListener(_onOrdersUpdated);
  }

  void _onOrdersUpdated() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void didUpdateWidget(covariant OrdersScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialTabIndex != oldWidget.initialTabIndex) {
      final target = widget.initialTabIndex.clamp(0, 2);
      if (_tabController.index != target) {
        _tabController.animateTo(target);
      }
    }
  }

  @override
  void dispose() {
    DummyData.ordersNotifier.removeListener(_onOrdersUpdated);
    _tabController.dispose();
    super.dispose();
  }

  void _showQrCodeModal(BuildContext context, RentalOrder order) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Center(
          child: Text(
            'Barcode & QR Serah Terima Mitra',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.forestPill,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.divider),
              ),
              child: Column(
                children: [
                  Container(
                    width: 150,
                    height: 150,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: AppColors.primary, width: 2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.qr_code_2,
                        size: 135,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  // Barcode Graphic
                  Container(
                    height: 38,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    color: Colors.white,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        3, 1, 2, 4, 1, 3, 2, 1, 4, 2, 1, 3, 4, 1, 2, 3, 1, 2, 4, 1, 2, 3, 1, 4, 2
                      ].map((w) {
                        return Container(
                          width: w.toDouble(),
                          color: (w % 2 == 0) ? Colors.black : Colors.white,
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    order.id,
                    style: const TextStyle(
                      letterSpacing: 2,
                      fontWeight: FontWeight.w800,
                      fontSize: 12,
                      fontFamily: 'monospace',
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Tunjukkan Barcode atau QR ini kepada petugas / scanner mitra Campku saat pengambilan & pengembalian alat.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 11,
                color: AppColors.textSecondary,
                height: 1.3,
              ),
            ),
          ],
        ),
        actions: [
          Center(
            child: TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text(
                'Tutup',
                style: TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Dialog Konfirmasi Selesaikan Pesanan & Pengembalian Alat
  void _showCompleteOrderDialog(BuildContext context, RentalOrder order) {
    bool isConditionGood = true;
    bool isComplete = true;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                top: 20,
                left: 20,
                right: 20,
                bottom: MediaQuery.of(ctx).viewInsets.bottom + 24,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 48,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.green.shade50,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.assignment_turned_in, color: Color(0xFF2E7D32), size: 26),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Konfirmasi Pesanan Selesai',
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                            ),
                            Text(
                              'Pengembalian alat ke Mitra Kaparak Outdoor',
                              style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.divider),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: order.displayImage != null
                                  ? Image.asset(
                                      order.displayImage!,
                                      width: 44,
                                      height: 44,
                                      fit: BoxFit.cover,
                                    )
                                  : Container(
                                      width: 44,
                                      height: 44,
                                      color: AppColors.forestPill,
                                      child: Icon(order.icon, color: AppColors.primary, size: 24),
                                    ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    order.itemName,
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppColors.textPrimary),
                                  ),
                                  Text(
                                    '${order.id} • ${order.duration}',
                                    style: const TextStyle(fontSize: 11, color: AppColors.textSecondary),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const Divider(height: 16, color: AppColors.divider),
                        _buildModalRow('Kode Booking', order.id, isBold: true),
                        const SizedBox(height: 4),
                        _buildModalRow('Total Terbayar', 'Rp ${order.totalPrice.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]}.')} (Lunas)', color: AppColors.primary),
                        const SizedBox(height: 4),
                        _buildModalRow('Pengembalian Deposit', 'Rp 50.000 (Otomatis Dikembalikan)', color: Colors.green.shade700),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'Checklist Verifikasi Pengembalian:',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                  ),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                    activeColor: AppColors.primary,
                    title: const Text('Peralatan telah dikembalikan ke basecamp dalam kondisi bersih', style: TextStyle(fontSize: 12)),
                    value: isConditionGood,
                    onChanged: (v) => setModalState(() => isConditionGood = v ?? false),
                  ),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                    activeColor: AppColors.primary,
                    title: const Text('Semua pasak, frame, dan tas pembungkus lengkap', style: TextStyle(fontSize: 12)),
                    value: isComplete,
                    onChanged: (v) => setModalState(() => isComplete = v ?? false),
                  ),
                  const SizedBox(height: 18),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pop(ctx);
                        final conditionNote = isComplete
                            ? 'Peralatan Lengkap, Bersih & Terverifikasi'
                            : 'Peralatan Diterima dengan Catatan';
                        DummyData.completeOrder(order.id, condition: conditionNote);

                        setState(() {});
                        _tabController.animateTo(2);

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            backgroundColor: const Color(0xFF2E7D32),
                            duration: const Duration(seconds: 4),
                            content: Row(
                              children: [
                                const Icon(Icons.check_circle, color: Colors.white),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    'Pesanan ${order.id} Selesai! Riwayat transaksi sukses tersimpan di daftar selesai.',
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                      icon: const Icon(Icons.check_circle, color: Colors.white),
                      label: const Text(
                        'Konfirmasi & Selesaikan Pesanan',
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  // Modal Bukti Transaksi / Invoice E-Receipt
  void _showTransactionInvoiceModal(BuildContext context, RentalOrder order) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        titlePadding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
        contentPadding: const EdgeInsets.all(20),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.verified, color: Color(0xFF2E7D32), size: 24),
            ),
            const SizedBox(width: 10),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Riwayat Transaksi Sukses',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                  ),
                  Text(
                    'Bukti Pembayaran & Pengembalian Selesai',
                    style: TextStyle(fontSize: 11, color: AppColors.textSecondary),
                  ),
                ],
              ),
            ),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.forestPill,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.divider),
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: order.displayImage != null
                          ? Image.asset(
                              order.displayImage!,
                              width: 44,
                              height: 44,
                              fit: BoxFit.cover,
                            )
                          : Container(
                              width: 44,
                              height: 44,
                              color: Colors.white,
                              child: Icon(order.icon, color: AppColors.primary, size: 24),
                            ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('ID: ${order.id} • ${order.itemName}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                          Text('Waktu Bayar: ${order.transactionDate}', style: const TextStyle(fontSize: 10, color: AppColors.textSecondary)),
                          if (order.completedAt != null)
                            Text('Waktu Selesai: ${order.completedAt}', style: const TextStyle(fontSize: 10, color: Color(0xFF2E7D32), fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              _buildModalRow('Penyewa', order.customerName),
              _buildModalRow('No. Handphone', order.customerPhone),
              _buildModalRow('Mitra Basecamp', 'Kaparak Outdoor Sumbar'),
              _buildModalRow('Barang Disewa', order.itemName),
              _buildModalRow('Periode Sewa', order.rentalPeriod),
              _buildModalRow('Durasi', order.duration),
              _buildModalRow('Metode Bayar', order.paymentMethod),
              _buildModalRow('Kondisi Pengembalian', order.returnCondition, color: Colors.green.shade800),
              _buildModalRow('Pengembalian Jaminan', 'Rp 50.000 (Dikembalikan)', color: Colors.green.shade800),
              const Divider(height: 20, color: AppColors.divider),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Total Pembayaran (Lunas)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                  Text(
                    'Rp ${order.totalPrice.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]}.')}',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF2E7D32)),
                  ),
                ],
              ),
            ],
          ),
        ),
        actions: [
          Center(
            child: TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Tutup', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _buildModalRow(String label, String value, {bool isBold = false, Color? color}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: TextStyle(
                fontSize: 11,
                fontWeight: isBold || color != null ? FontWeight.bold : FontWeight.w500,
                color: color ?? AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _rentAgain(RentalOrder order) {
    final eq = DummyData.popularEquipments.firstWhere(
      (e) => order.itemName.toLowerCase().contains(e.name.toLowerCase()) || e.name.toLowerCase().contains(order.itemName.toLowerCase()),
      orElse: () => DummyData.popularEquipments.first,
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CheckoutPaymentScreen(
          equipment: eq,
          days: 2,
          includeInsurance: true,
        ),
      ),
    ).then((_) {
      setState(() {});
    });
  }

  Widget _buildFilterChips() {
    final filters = [
      'Semua',
      'Pesanan Dibuat',
      'Pesanan Disiapkan',
      'Pesanan Siap Dijemput',
      'Pesanan Selesai',
    ];

    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: AppColors.divider.withValues(alpha: 0.6))),
      ),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, idx) {
          final filter = filters[idx];
          final isSelected = _selectedStatusFilter == filter;
          return FilterChip(
            selected: isSelected,
            label: Text(
              filter,
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                color: isSelected ? Colors.white : AppColors.textPrimary,
              ),
            ),
            selectedColor: AppColors.primary,
            backgroundColor: AppColors.background,
            side: BorderSide(color: isSelected ? AppColors.primary : AppColors.divider),
            showCheckmark: false,
            onSelected: (val) {
              setState(() {
                _selectedStatusFilter = filter;
                if (filter == 'Pesanan Selesai' && _tabController.index != 2) {
                  _tabController.animateTo(2);
                } else if (filter != 'Semua' && filter != 'Pesanan Selesai' && _tabController.index == 2) {
                  _tabController.animateTo(1);
                }
              });
            },
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isMitra = UserSession.isPartner;
    final allCount = DummyData.sampleOrders.length;
    final activeCount = DummyData.activeOrders.length;
    final completedCount = DummyData.completedOrders.length;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          isMitra ? 'Daftar Transaksi Toko & Sewa' : 'Daftar Pemesanan & Sewa',
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        backgroundColor: AppColors.primary,
        elevation: 0,
        centerTitle: false,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          indicatorWeight: 3,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white60,
          tabs: [
            Tab(text: 'Semua ($allCount)'),
            Tab(text: 'Aktif ($activeCount)'),
            Tab(text: 'Selesai ($completedCount)'),
          ],
        ),
      ),
      body: Column(
        children: [
          _buildFilterChips(),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildOrderList(DummyData.sampleOrders, tabType: 'Semua'),
                _buildOrderList(DummyData.activeOrders, tabType: 'Aktif'),
                _buildOrderList(DummyData.completedOrders, tabType: 'Selesai'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderList(List<RentalOrder> orders, {required String tabType}) {
    final filtered = orders.where((o) {
      if (_selectedStatusFilter == 'Semua') return true;
      if (_selectedStatusFilter == 'Pesanan Dibuat') return o.isCreated;
      if (_selectedStatusFilter == 'Pesanan Disiapkan') return o.isPreparing;
      if (_selectedStatusFilter == 'Pesanan Siap Dijemput') return o.isReadyPickup;
      if (_selectedStatusFilter == 'Pesanan Selesai') return o.isCompleted;
      return true;
    }).toList();

    if (filtered.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                tabType == 'Selesai' ? Icons.task_alt : Icons.inventory_2_outlined,
                size: 64,
                color: tabType == 'Selesai' ? Colors.green.shade300 : AppColors.textSecondary,
              ),
              const SizedBox(height: 14),
              Text(
                tabType == 'Selesai'
                    ? 'Belum ada transaksi di daftar pesanan selesai.'
                    : 'Belum ada data pemesanan di kategori $tabType.',
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppColors.textPrimary),
              ),
              const SizedBox(height: 6),
              Text(
                tabType == 'Selesai'
                    ? 'Ketika pesanan aktif selesai dan alat dikembalikan, riwayat transaksi sukses akan otomatis terbaca di sini.'
                    : 'Pesanan Anda yang aktif atau telah selesai akan muncul di tab ini.',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 12, color: AppColors.textSecondary, height: 1.3),
              ),
            ],
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: filtered.length,
      itemBuilder: (context, index) {
        final order = filtered[index];
        final isCompleted = order.isCompleted;
        final isActive = order.isActive;

        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isCompleted
                  ? Colors.green.shade200
                  : (isActive ? AppColors.primary.withValues(alpha: 0.3) : AppColors.divider),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Order Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(order.icon, color: isCompleted ? const Color(0xFF2E7D32) : AppColors.primary, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        order.id,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: isCompleted
                          ? Colors.green.shade50
                          : (order.isReadyPickup
                              ? Colors.blue.shade50
                              : (order.isPreparing ? Colors.orange.shade50 : AppColors.forestPill)),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isCompleted
                            ? Colors.green.shade300
                            : (order.isReadyPickup
                                ? Colors.blue.shade200
                                : (order.isPreparing ? Colors.orange.shade200 : AppColors.primary.withValues(alpha: 0.2))),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (isCompleted) ...[
                          const Icon(Icons.check_circle, size: 12, color: Color(0xFF2E7D32)),
                          const SizedBox(width: 4),
                        ],
                        Text(
                          isCompleted ? 'Selesai (Transaksi Sukses)' : order.status,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: isCompleted
                                ? const Color(0xFF2E7D32)
                                : (order.isReadyPickup
                                    ? const Color(0xFF1565C0)
                                    : (order.isPreparing ? const Color(0xFFD84315) : AppColors.primary)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const Divider(height: 20, color: AppColors.divider),

              // Order Body with Item Image
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: order.displayImage != null
                        ? Image.asset(
                            order.displayImage!,
                            width: 64,
                            height: 64,
                            fit: BoxFit.cover,
                          )
                        : Container(
                            width: 64,
                            height: 64,
                            color: AppColors.forestPill,
                            child: Icon(order.icon, color: AppColors.primary, size: 30),
                          ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          order.itemName,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(Icons.date_range, size: 14, color: AppColors.textSecondary),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                order.rentalPeriod,
                                style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Text(
                              '(${order.duration})',
                              style: TextStyle(
                                fontSize: 12,
                                color: isCompleted ? const Color(0xFF2E7D32) : AppColors.primaryLight,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        const Row(
                          children: [
                            Icon(Icons.storefront, size: 13, color: AppColors.primary),
                            SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                'Mitra Toko: Kaparak Outdoor Sumbar',
                                style: TextStyle(fontSize: 11, color: AppColors.primary, fontWeight: FontWeight.w600),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              // Guidance Status Pesanan Pelanggan
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                decoration: BoxDecoration(
                  color: isCompleted
                      ? const Color(0xFFF1F8E9)
                      : (order.isReadyPickup
                          ? const Color(0xFFE3F2FD)
                          : (order.isPreparing ? const Color(0xFFFFF3E0) : AppColors.forestPill)),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Icon(
                      isCompleted
                          ? Icons.check_circle_outline
                          : (order.isReadyPickup
                              ? Icons.pin_drop
                              : (order.isPreparing ? Icons.build_circle_outlined : (order.isRented ? Icons.hiking : Icons.schedule))),
                      size: 14,
                      color: isCompleted
                          ? const Color(0xFF2E7D32)
                          : (order.isReadyPickup
                              ? const Color(0xFF1565C0)
                              : (order.isPreparing ? const Color(0xFFD84315) : AppColors.primary)),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        order.isCompleted
                            ? 'Barang dikembalikan & transaksi sukses tercatat'
                            : (order.isReadyPickup
                                ? 'Peralatan siap diambil di Basecamp Kaparak Outdoor'
                                : (order.isPreparing
                                    ? 'Mitra sedang menyiapkan & packing perlengkapan'
                                    : (order.isRented
                                        ? 'Perlengkapan sedang aktif disewa'
                                        : 'Pesanan telah dibuat & pembayaran terkonfirmasi'))),
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w600,
                          color: isCompleted
                              ? const Color(0xFF1B5E20)
                              : (order.isReadyPickup
                                  ? const Color(0xFF0D47A1)
                                  : (order.isPreparing ? const Color(0xFFBF360C) : AppColors.primary)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // KOTAK INFORMASI RIWAYAT TRANSAKSI SUKSES (UNTUK ORDER SELESAI ATAU AKTIF)
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isCompleted ? const Color(0xFFF4FBF4) : AppColors.background,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isCompleted ? Colors.green.shade200 : AppColors.divider,
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Row(
                          children: [
                            Icon(Icons.payments_outlined, size: 14, color: AppColors.textSecondary),
                            SizedBox(width: 6),
                            Text('Status Transaksi:', style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.green.shade100,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Text(
                            'LUNAS (SUKSES)',
                            style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Color(0xFF1B5E20)),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Metode Bayar:', style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                        Text(order.paymentMethod, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Waktu Bayar:', style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                        Text(order.transactionDate, style: const TextStyle(fontSize: 11, color: AppColors.textPrimary)),
                      ],
                    ),
                    if (isCompleted && order.completedAt != null) ...[
                      const SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Waktu Selesai:', style: TextStyle(fontSize: 11, color: Color(0xFF2E7D32), fontWeight: FontWeight.w600)),
                          Text(order.completedAt!, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF2E7D32))),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Deposit Rp 50.000:', style: TextStyle(fontSize: 11, color: Color(0xFF2E7D32))),
                          const Text('✓ Telah Dikembalikan', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF2E7D32))),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // Total Price
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Total Pembayaran',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  Text(
                    'Rp ${order.totalPrice.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]}.')}',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: isCompleted ? const Color(0xFF2E7D32) : AppColors.primary,
                    ),
                  ),
                ],
              ),

              // TOMBOL AKSI JIKA SELESAI
              if (isCompleted) ...[
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _showTransactionInvoiceModal(context, order),
                        icon: const Icon(Icons.receipt_long, size: 16, color: Color(0xFF2E7D32)),
                        label: const Text(
                          'Bukti Transaksi',
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFF2E7D32),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Color(0xFF2E7D32)),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          padding: const EdgeInsets.symmetric(vertical: 10),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () => _rentAgain(order),
                        icon: const Icon(Icons.refresh, size: 16, color: Colors.white),
                        label: const Text(
                          'Sewa Lagi',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          padding: const EdgeInsets.symmetric(vertical: 10),
                        ),
                      ),
                    ),
                  ],
                ),
              ],

              // TOMBOL AKSI JIKA MASIH AKTIF
              if (isActive) ...[
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _showQrCodeModal(context, order),
                        icon: const Icon(
                          Icons.qr_code_scanner,
                          size: 16,
                          color: AppColors.primary,
                        ),
                        label: const Text(
                          'Barcode / QR',
                          style: TextStyle(
                            fontSize: 11,
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: AppColors.primary),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          padding: const EdgeInsets.symmetric(vertical: 10),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => OrderStatusScreen(initialOrderId: order.id),
                            ),
                          );
                        },
                        icon: const Icon(Icons.location_searching, size: 14, color: AppColors.primary),
                        label: const Text(
                          'Lacak',
                          style: TextStyle(fontSize: 11, color: AppColors.primary, fontWeight: FontWeight.bold),
                        ),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: AppColors.primary),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          padding: const EdgeInsets.symmetric(vertical: 10),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => _showCompleteOrderDialog(context, order),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF2E7D32),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          padding: const EdgeInsets.symmetric(vertical: 10),
                        ),
                        child: const Text(
                          'Selesai',
                          style: TextStyle(fontSize: 11, color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}
