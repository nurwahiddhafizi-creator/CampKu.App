import 'package:flutter/material.dart';

import '../models/camp_models.dart';
import '../theme/app_colors.dart';
import 'main_navigation_screen.dart';

class OrderStatusScreen extends StatefulWidget {
  final String? initialOrderId;

  const OrderStatusScreen({super.key, this.initialOrderId});

  @override
  State<OrderStatusScreen> createState() => _OrderStatusScreenState();
}

class _OrderStatusScreenState extends State<OrderStatusScreen> {
  String? _selectedOrderId;

  @override
  void initState() {
    super.initState();
    _selectedOrderId = widget.initialOrderId;
    DummyData.ordersNotifier.addListener(_onOrdersUpdated);
  }

  void _onOrdersUpdated() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    DummyData.ordersNotifier.removeListener(_onOrdersUpdated);
    super.dispose();
  }

  RentalOrder get _currentOrder {
    if (DummyData.sampleOrders.isEmpty) {
      return const RentalOrder(
        id: 'EMPTY',
        itemName: 'Belum Ada Pesanan',
        rentalPeriod: '-',
        duration: '-',
        totalPrice: 0,
        status: 'Tidak Aktif',
        statusColor: Colors.grey,
        icon: Icons.inventory_2,
      );
    }
    if (_selectedOrderId != null) {
      final found = DummyData.sampleOrders.firstWhere(
        (o) => o.id == _selectedOrderId,
        orElse: () => DummyData.sampleOrders.first,
      );
      return found;
    }
    // Default to first active order, or first order
    final active = DummyData.activeOrders;
    if (active.isNotEmpty) {
      return active.first;
    }
    return DummyData.sampleOrders.first;
  }

  void _completeCurrentOrder() {
    final order = _currentOrder;
    DummyData.completeOrder(order.id);
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: const Color(0xFF2E7D32),
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'Pesanan ${order.id} berhasil diselesaikan! Riwayat transaksi sukses tersimpan di daftar selesai.',
                style: const TextStyle(fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final order = _currentOrder;
    final isCompleted = order.isCompleted;
    final isCreated = order.isCreated;
    final isPreparing = order.isPreparing;
    final isReadyPickup = order.isReadyPickup;
    final isRented = order.isRented;
    final isActive = order.isActive && order.id != 'EMPTY';

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          'Pelacak Status Pemesanan',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 17),
        ),
        backgroundColor: AppColors.primary,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Pilihan Order Dropdown
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.divider),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Row(
              children: [
                const Icon(Icons.receipt_long, color: AppColors.primary, size: 22),
                const SizedBox(width: 10),
                Expanded(
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      isExpanded: true,
                      value: order.id,
                      items: DummyData.sampleOrders.map((o) {
                        return DropdownMenuItem<String>(
                          value: o.id,
                          child: Text(
                            '${o.id} - ${o.itemName} (${o.status})',
                            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                            overflow: TextOverflow.ellipsis,
                          ),
                        );
                      }).toList(),
                      onChanged: (val) {
                        if (val != null) {
                          setState(() {
                            _selectedOrderId = val;
                          });
                        }
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Info Card Pesanan Terpilih
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isCompleted ? Colors.green.shade200 : AppColors.divider,
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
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
                                    color: AppColors.forestPill,
                                    child: Icon(order.icon, color: isCompleted ? const Color(0xFF2E7D32) : AppColors.primary, size: 24),
                                  ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  order.itemName,
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(
                                  'Durasi: ${order.duration} • ${order.rentalPeriod}',
                                  style: const TextStyle(fontSize: 11, color: AppColors.textSecondary),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: isCompleted
                            ? Colors.green.shade50
                            : (isReadyPickup ? Colors.blue.shade50 : (isPreparing ? Colors.orange.shade50 : AppColors.forestPill)),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: isCompleted
                              ? Colors.green.shade300
                              : (isReadyPickup ? Colors.blue.shade200 : (isPreparing ? Colors.orange.shade200 : Colors.transparent)),
                        ),
                      ),
                      child: Text(
                        isCompleted ? 'Selesai' : order.status,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: isCompleted
                              ? const Color(0xFF2E7D32)
                              : (isReadyPickup
                                  ? const Color(0xFF1565C0)
                                  : (isPreparing ? const Color(0xFFD84315) : AppColors.primary)),
                        ),
                      ),
                    ),
                  ],
                ),
                const Divider(height: 20, color: AppColors.divider),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Total Pembayaran (Lunas):', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                    Text(
                      'Rp ${order.totalPrice.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]}.')}',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: isCompleted ? const Color(0xFF2E7D32) : AppColors.primary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Metode Pembayaran:', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                    Text(order.paymentMethod, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Live Status Guidance Banner (Informasi Status Pesanan Pelanggan)
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: isCompleted
                  ? const Color(0xFFE8F5E9)
                  : (isReadyPickup
                      ? const Color(0xFFE3F2FD)
                      : (isPreparing ? const Color(0xFFFFF3E0) : AppColors.forestPill)),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: isCompleted
                    ? Colors.green.shade300
                    : (isReadyPickup
                        ? Colors.blue.shade300
                        : (isPreparing ? Colors.orange.shade300 : AppColors.primary.withValues(alpha: 0.3))),
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  isCompleted
                      ? Icons.check_circle
                      : (isReadyPickup
                          ? Icons.store
                          : (isPreparing ? Icons.inventory_2 : (isRented ? Icons.hiking : Icons.receipt_long))),
                  color: isCompleted
                      ? const Color(0xFF2E7D32)
                      : (isReadyPickup
                          ? const Color(0xFF1565C0)
                          : (isPreparing ? const Color(0xFFD84315) : AppColors.primary)),
                  size: 24,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Informasi Status Pesanan: ${order.status}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                          color: isCompleted
                              ? const Color(0xFF1B5E20)
                              : (isReadyPickup
                                  ? const Color(0xFF0D47A1)
                                  : (isPreparing ? const Color(0xFFBF360C) : AppColors.textPrimary)),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        isCompleted
                            ? 'Peralatan telah dikembalikan ke basecamp Mitra Kaparak. Jaminan deposit Rp 50.000 telah dikembalikan dan transaksi sukses tercatat di tab Selesai.'
                            : (isReadyPickup
                                ? 'Peralatan SIAP DIJEMPUT di Basecamp Kaparak Outdoor Sumbar! Tunjukkan barcode/QR booking ${order.id} kepada kasir saat mengambil alat.'
                                : (isPreparing
                                    ? 'Mitra Kaparak sedang menyiapkan alat, memeriksa tenda & kelengkapan frame sebelum diserahkan.'
                                    : (isRented
                                        ? 'Peralatan sedang dalam masa sewa aktif. Harap kembalikan alat sebelum masa sewa berakhir.'
                                        : 'Pesanan telah dibuat dan pembayaran telah terkonfirmasi lunas. Menunggu mitra mulai menyiapkan barang.'))),
                        style: const TextStyle(fontSize: 11, color: AppColors.textPrimary, height: 1.3),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Basecamp Location Card
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.black87,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Row(
              children: [
                Icon(Icons.storefront, color: Colors.amber, size: 24),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Mitra Penyerahan & Pengembalian Alat:',
                        style: TextStyle(fontSize: 11, color: Colors.white70),
                      ),
                      Text(
                        'Kaparak Outdoor Sumbar',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.amber),
                      ),
                      Text(
                        'Jl. Khatib Sulaiman No. 123, Padang (Siap 24 Jam)',
                        style: TextStyle(fontSize: 11, color: Colors.white70),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // TITLE TIMELINE
          const Text(
            'Progres Alur Sewa & Pengembalian:',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
          ),
          const SizedBox(height: 12),

          // TAHAP 1: Pesanan Dibuat & Transaksi Sukses
          _buildStatusCard(
            title: 'Pesanan Dibuat & Transaksi Sukses',
            subtitle: 'Pembayaran telah terverifikasi via ${order.paymentMethod}. E-Tiket aktif.',
            icon: Icons.receipt_long,
            isCompleted: true,
            isActive: isCreated,
          ),
          _buildConnector(isDone: isPreparing || isReadyPickup || isRented || isCompleted),

          // TAHAP 2: Pesanan Disiapkan
          _buildStatusCard(
            title: 'Pesanan Disiapkan oleh Mitra Kaparak',
            subtitle: isPreparing
                ? 'Mitra Kaparak sedang memeriksa kondisi fisik, pasak, dan packing alat.'
                : (isCreated
                    ? 'Menunggu mitra mulai menyiapkan alat di basecamp.'
                    : 'Perlengkapan telah diperiksa & disiapkan mitra di basecamp.'),
            icon: Icons.inventory_2,
            isCompleted: isPreparing || isReadyPickup || isRented || isCompleted,
            isActive: isPreparing,
          ),
          _buildConnector(isDone: isReadyPickup || isRented || isCompleted),

          // TAHAP 3: Pesanan Siap Dijemput
          _buildStatusCard(
            title: 'Pesanan Siap Dijemput di Basecamp',
            subtitle: isReadyPickup
                ? 'Alat siap diambil! Tunjukkan Barcode / QR ke petugas di Basecamp Kaparak.'
                : (isRented || isCompleted
                    ? 'Alat telah diambil di Basecamp Kaparak Outdoor.'
                    : 'Menunggu alat selesai disiapkan di basecamp.'),
            icon: Icons.store,
            isCompleted: isReadyPickup || isRented || isCompleted,
            isActive: isReadyPickup,
          ),
          _buildConnector(isDone: isRented || isCompleted),

          // TAHAP 4: Sedang Disewa
          _buildStatusCard(
            title: 'Sedang Disewa (Alat Digunakan)',
            subtitle: isRented
                ? 'Peralatan sedang Anda gunakan untuk berkemah (${order.rentalPeriod}).'
                : (isCompleted
                    ? 'Periode sewa ${order.duration} telah berhasil dilewati.'
                    : 'Tahap penggunaan alat setelah serah terima di basecamp.'),
            icon: Icons.hiking,
            isCompleted: isRented || isCompleted,
            isActive: isRented,
          ),
          _buildConnector(isDone: isCompleted),

          // TAHAP 5: Pengembalian Selesai
          _buildStatusCard(
            title: isCompleted ? 'Pengembalian Selesai (Transaksi Ditutup)' : 'Pengembalian Alat & Pesanan Selesai',
            subtitle: isCompleted
                ? 'Alat telah diterima kembali oleh mitra. Jaminan deposit Rp 50.000 telah dilepas. Status tersimpan di riwayat transaksi sukses.'
                : 'Serahkan alat kembali ke basecamp Mitra Kaparak untuk menyelesaikan pesanan.',
            icon: isCompleted ? Icons.task_alt : Icons.hourglass_top,
            isCompleted: isCompleted,
            isActive: false,
          ),
          const SizedBox(height: 20),

          // TOMBOL AKSI BERDASARKAN STATUS
          if (isActive) ...[
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.green.shade300),
              ),
              child: Column(
                children: [
                  const Row(
                    children: [
                      Icon(Icons.info_outline, color: Color(0xFF2E7D32), size: 20),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Sudah selesai menggunakan alat camping?',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF1B5E20)),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Kembalikan alat ke basecamp mitra untuk menyelesaikan pesanan dan mencatat riwayat transaksi sukses.',
                    style: TextStyle(fontSize: 11, color: AppColors.textSecondary),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _completeCurrentOrder,
                      icon: const Icon(Icons.assignment_turned_in, color: Colors.white),
                      label: const Text(
                        'Konfirmasi Pengembalian & Selesaikan Pesanan',
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2E7D32),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ] else if (isCompleted) ...[
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.green.shade300),
              ),
              child: Column(
                children: [
                  const Row(
                    children: [
                      Icon(Icons.check_circle, color: Color(0xFF2E7D32), size: 24),
                      SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Pesanan Telah Selesai!',
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF1B5E20)),
                            ),
                            Text(
                              'Transaksi sukses telah tersimpan di daftar pesanan selesai.',
                              style: TextStyle(fontSize: 11, color: Color(0xFF2E7D32)),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const MainNavigationScreen(initialIndex: 1, initialOrderTabIndex: 2),
                          ),
                          (route) => false,
                        );
                      },
                      icon: const Icon(Icons.receipt_long, color: Colors.white),
                      label: const Text(
                        'Buka di Daftar Pemesanan Selesai',
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2E7D32),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildStatusCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required bool isCompleted,
    required bool isActive,
  }) {
    Color cardBorder;
    Color iconColor;
    Color iconBg;

    if (isCompleted) {
      cardBorder = Colors.green.shade300;
      iconColor = Colors.white;
      iconBg = const Color(0xFF2E7D32);
    } else if (isActive) {
      cardBorder = AppColors.primary;
      iconColor = Colors.white;
      iconBg = AppColors.primary;
    } else {
      cardBorder = Colors.grey.withValues(alpha: 0.2);
      iconColor = Colors.grey;
      iconBg = Colors.grey.withValues(alpha: 0.1);
    }

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        color: isCompleted
            ? Colors.green.shade50.withValues(alpha: 0.4)
            : (isActive ? AppColors.primary.withValues(alpha: 0.06) : Colors.white),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: cardBorder,
          width: (isCompleted || isActive) ? 1.5 : 1.0,
        ),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: iconBg,
            shape: BoxShape.circle,
          ),
          child: Icon(
            isCompleted ? Icons.check : icon,
            color: iconColor,
            size: 20,
          ),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isCompleted
                ? const Color(0xFF1B5E20)
                : (isActive ? AppColors.primary : Colors.black87),
            fontSize: 14,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 3),
          child: Text(
            subtitle,
            style: TextStyle(
              color: isCompleted ? Colors.green.shade800 : Colors.grey.shade600,
              fontSize: 11,
              height: 1.25,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildConnector({required bool isDone}) {
    return Padding(
      padding: const EdgeInsets.only(left: 34),
      child: Container(
        height: 20,
        width: 2.5,
        color: isDone ? const Color(0xFF2E7D32) : Colors.grey.withValues(alpha: 0.3),
      ),
    );
  }
}
