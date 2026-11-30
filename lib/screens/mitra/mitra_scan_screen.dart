import 'package:flutter/material.dart';

import '../../models/camp_models.dart';
import '../../theme/app_colors.dart';

class MitraScanScreen extends StatefulWidget {
  const MitraScanScreen({super.key});

  @override
  State<MitraScanScreen> createState() => _MitraScanScreenState();
}

class _MitraScanScreenState extends State<MitraScanScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _codeController = TextEditingController();
  late AnimationController _animController;
  bool _isChecking = false;
  int _filterIndex = 0; // 0: Semua, 1: Aktif, 2: Selesai

  @override
  void initState() {
    super.initState();
    DummyData.ordersNotifier.addListener(_onOrdersUpdated);
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  void _onOrdersUpdated() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    DummyData.ordersNotifier.removeListener(_onOrdersUpdated);
    _animController.dispose();
    _codeController.dispose();
    super.dispose();
  }

  void _verifyOrder(RentalOrder order) {
    setState(() => _isChecking = true);

    Future.delayed(const Duration(milliseconds: 600), () {
      if (!mounted) return;
      setState(() => _isChecking = false);
      _showVerifiedDetailSheet(order);
    });
  }

  void _showVerifiedDetailSheet(RentalOrder order) {
    bool checkFrame = true;
    bool checkAccessories = true;
    bool checkClean = true;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return Padding(
              padding: EdgeInsets.only(
                top: 20,
                left: 20,
                right: 20,
                bottom: MediaQuery.of(ctx).viewInsets.bottom + 24,
              ),
              child: SingleChildScrollView(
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
                    const SizedBox(height: 14),

                    // Header Status Konfirmasi
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: order.isCompleted
                            ? Colors.green.shade100
                            : (order.isReadyPickup
                                  ? Colors.blue.shade50
                                  : (order.isPreparing
                                        ? Colors.orange.shade50
                                        : Colors.green.shade50)),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: order.isCompleted
                              ? Colors.green.shade300
                              : (order.isReadyPickup
                                    ? Colors.blue.shade300
                                    : (order.isPreparing
                                          ? Colors.orange.shade300
                                          : Colors.green.shade300)),
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            order.isCompleted
                                ? Icons.task_alt
                                : (order.isReadyPickup
                                      ? Icons.store
                                      : (order.isPreparing
                                            ? Icons.inventory_2
                                            : Icons.check_circle)),
                            color: order.isCompleted
                                ? const Color(0xFF2E7D32)
                                : (order.isReadyPickup
                                      ? const Color(0xFF1565C0)
                                      : (order.isPreparing
                                            ? const Color(0xFFD84315)
                                            : const Color(0xFF2E7D32))),
                            size: 28,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  order.isCompleted
                                      ? 'PESANAN TELAH SELESAI (SUKSES)'
                                      : 'STATUS: ${order.status.toUpperCase()} (LUNAS)',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                    color: order.isCompleted
                                        ? const Color(0xFF1B5E20)
                                        : (order.isReadyPickup
                                              ? const Color(0xFF0D47A1)
                                              : (order.isPreparing
                                                    ? const Color(0xFFBF360C)
                                                    : const Color(0xFF1B5E20))),
                                  ),
                                ),
                                Text(
                                  order.isCompleted
                                      ? 'Alat telah dikembalikan & transaksi tercatat sukses di sistem.'
                                      : 'Barcode valid & lunas. Mitra dapat memproses perubahan status.',
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Mitra Info Card
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(6),
                            child: Image.asset(
                              'assets/images/logo_kaparak.jpg',
                              width: 50,
                              height: 28,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(width: 10),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Mitra Penyerahan: Kaparak Outdoor Sumbar',
                                  style: TextStyle(
                                    color: Colors.amber,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 11,
                                  ),
                                ),
                                Text(
                                  'Petugas: Rafi (Kasir Store)',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 10,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Data Penyewa & Transaksi
                    const Text(
                      'Rincian Transaksi Penyewa:',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.divider),
                      ),
                      child: Column(
                        children: [
                          _buildDetailRow(
                            'Kode Booking',
                            order.id,
                            isBold: true,
                          ),
                          _buildDetailRow(
                            'Nama Pelanggan',
                            order.customerName,
                            isBold: true,
                          ),
                          _buildDetailRow('No. WhatsApp', order.customerPhone),
                          _buildDetailRow(
                            'Alat Camping',
                            order.itemName,
                            isBold: true,
                          ),
                          _buildDetailRow('Periode Sewa', order.rentalPeriod),
                          _buildDetailRow('Durasi', order.duration),
                          _buildDetailRow(
                            'Metode Pembayaran',
                            order.paymentMethod,
                          ),
                          const Divider(color: AppColors.divider),
                          _buildDetailRow(
                            'Total Pembayaran',
                            'Rp ${order.totalPrice.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]}.')} (Lunas)',
                            highlightColor: AppColors.primary,
                          ),
                          _buildDetailRow(
                            'Status Deposit',
                            'Rp 50.000 (Tersimpan Aman)',
                            highlightColor: AppColors.accentAmber,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Checklist Verifikasi Fisik oleh Mitra
                    const Text(
                      'Checklist Serah Terima Fisik Alat:',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Material(
                      color: Colors.transparent,
                      child: Column(
                        children: [
                          CheckboxListTile(
                            contentPadding: EdgeInsets.zero,
                            dense: true,
                            activeColor: AppColors.primary,
                            title: const Text(
                              'Kondisi fisik alat bersih & tidak ada sobekan',
                              style: TextStyle(fontSize: 12),
                            ),
                            value: checkClean,
                            onChanged: (v) =>
                                setSheetState(() => checkClean = v ?? false),
                          ),
                          CheckboxListTile(
                            contentPadding: EdgeInsets.zero,
                            dense: true,
                            activeColor: AppColors.primary,
                            title: const Text(
                              'Frame, pasak, dan aksesoris lengkap',
                              style: TextStyle(fontSize: 12),
                            ),
                            value: checkFrame,
                            onChanged: (v) =>
                                setSheetState(() => checkFrame = v ?? false),
                          ),
                          CheckboxListTile(
                            contentPadding: EdgeInsets.zero,
                            dense: true,
                            activeColor: AppColors.primary,
                            title: const Text(
                              'Identitas penyewa sesuai dengan KTP',
                              style: TextStyle(fontSize: 12),
                            ),
                            value: checkAccessories,
                            onChanged: (v) => setSheetState(
                              () => checkAccessories = v ?? false,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Tombol Aksi Serah Terima & Pengembalian Selesai
                    if (order.isCompleted) ...[
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          onPressed: () => Navigator.pop(ctx),
                          icon: const Icon(
                            Icons.check_circle,
                            color: Color(0xFF2E7D32),
                          ),
                          label: const Text(
                            'Pesanan Ini Sudah Selesai & Lunas (Tutup)',
                            style: TextStyle(
                              color: Color(0xFF2E7D32),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Color(0xFF2E7D32)),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                    ] else if (order.isCreated) ...[
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            Navigator.pop(ctx);
                            DummyData.updateOrderStatus(
                              order.id,
                              'Pesanan Disiapkan',
                            );
                            setState(() {});
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                backgroundColor: const Color(0xFFE65100),
                                content: Text(
                                  'Pesanan ${order.id} mulai disiapkan oleh Mitra!',
                                ),
                              ),
                            );
                          },
                          icon: const Icon(
                            Icons.inventory_2,
                            color: Colors.white,
                            size: 18,
                          ),
                          label: const Text(
                            'Mulai Siapkan Perlengkapan',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFE65100),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                    ] else if (order.isPreparing) ...[
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            Navigator.pop(ctx);
                            DummyData.updateOrderStatus(
                              order.id,
                              'Pesanan Siap Dijemput',
                            );
                            setState(() {});
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                backgroundColor: const Color(0xFF1E88E5),
                                content: Text(
                                  'Pesanan ${order.id} ditandai Siap Dijemput di basecamp!',
                                ),
                              ),
                            );
                          },
                          icon: const Icon(
                            Icons.store,
                            color: Colors.white,
                            size: 18,
                          ),
                          label: const Text(
                            'Tandai Siap Dijemput di Basecamp',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF1E88E5),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                    ] else ...[
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () {
                                Navigator.pop(ctx);
                                DummyData.updateOrderStatus(
                                  order.id,
                                  'Sedang Disewa',
                                );
                                setState(() {});
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    backgroundColor: AppColors.primary,
                                    content: Text(
                                      'Alat untuk ${order.customerName} (${order.id}) berhasil diserahkan!',
                                    ),
                                  ),
                                );
                              },
                              icon: const Icon(
                                Icons.handshake,
                                color: AppColors.primary,
                                size: 16,
                              ),
                              label: const Text(
                                'Serah Terima',
                                style: TextStyle(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 11,
                                ),
                              ),
                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(
                                  color: AppColors.primary,
                                ),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 12,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () {
                                Navigator.pop(ctx);
                                DummyData.completeOrder(
                                  order.id,
                                  condition:
                                      'Diverifikasi Rafi (Kasir Kaparak)',
                                );
                                setState(() {});
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    backgroundColor: const Color(0xFF2E7D32),
                                    content: Text(
                                      'Pengembalian ${order.id} Selesai! Riwayat transaksi sukses tersimpan.',
                                    ),
                                  ),
                                );
                              },
                              icon: const Icon(
                                Icons.task_alt,
                                color: Colors.white,
                                size: 16,
                              ),
                              label: const Text(
                                'Selesai Sewa',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 11,
                                ),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF2E7D32),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 12,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildDetailRow(
    String label,
    String value, {
    bool isBold = false,
    Color? highlightColor,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: AppColors.textSecondary,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 11,
              fontWeight: isBold || highlightColor != null
                  ? FontWeight.bold
                  : FontWeight.normal,
              color: highlightColor ?? AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          'Scanner Barcode Mitra Kaparak',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 17,
          ),
        ),
        backgroundColor: Colors.black87,
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Image.asset(
                'assets/images/logo_kaparak.jpg',
                width: 44,
                height: 26,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Area Viewfinder Scanner Kamera Interaktif
            Container(
              height: 250,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: Colors.amber.withValues(alpha: 0.6),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.2),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Latar Scanner
                  const Center(
                    child: Icon(
                      Icons.qr_code_scanner,
                      size: 130,
                      color: Colors.white24,
                    ),
                  ),

                  // Kotak Bidik Scanner
                  Container(
                    width: 190,
                    height: 190,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.amber, width: 2.5),
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),

                  // Laser Animasi Bergerak
                  AnimatedBuilder(
                    animation: _animController,
                    builder: (context, child) {
                      return Positioned(
                        top: 40 + (_animController.value * 150),
                        child: Container(
                          width: 180,
                          height: 3,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                Colors.transparent,
                                Colors.redAccent,
                                Colors.amber,
                                Colors.transparent,
                              ],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.amber.withValues(alpha: 0.8),
                                blurRadius: 8,
                                spreadRadius: 1,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),

                  // Keterangan Bawah
                  Positioned(
                    bottom: 12,
                    child: Text(
                      _isChecking
                          ? '⏳ Memverifikasi Pembayaran Gateway...'
                          : 'Arahkan ke Barcode / QR E-Tiket Pelanggan',
                      style: TextStyle(
                        color: _isChecking ? Colors.amber : Colors.white70,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // Input Manual Barcode / Kode Booking
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.divider),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Input Manual Kode Booking / Barcode:',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _codeController,
                          decoration: InputDecoration(
                            hintText: 'Contoh: CPK-202611-09',
                            hintStyle: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                            prefixIcon: const Icon(
                              Icons.qr_code,
                              color: AppColors.primary,
                              size: 20,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(
                                color: AppColors.divider,
                              ),
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 10,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: () {
                          final code = _codeController.text.trim();
                          final matchedOrder = DummyData.sampleOrders
                              .firstWhere(
                                (o) => o.id.toLowerCase() == code.toLowerCase(),
                                orElse: () => DummyData.sampleOrders.first,
                              );
                          _verifyOrder(matchedOrder);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black87,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 12,
                          ),
                        ),
                        child: const Text(
                          'Cek Tiket',
                          style: TextStyle(
                            color: Colors.amber,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Daftar Transaksi Pelanggan Terkonfirmasi
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Daftar Transaksi Pelanggan:',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(
                  'Total: ${DummyData.sampleOrders.length}',
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Chips Filter Status Transaksi Mitra
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildMitraFilterChip(
                    0,
                    'Semua (${DummyData.sampleOrders.length})',
                  ),
                  const SizedBox(width: 6),
                  _buildMitraFilterChip(
                    1,
                    'Pesanan Dibuat (${DummyData.sampleOrders.where((o) => o.isCreated).length})',
                  ),
                  const SizedBox(width: 6),
                  _buildMitraFilterChip(
                    2,
                    'Pesanan Disiapkan (${DummyData.sampleOrders.where((o) => o.isPreparing).length})',
                  ),
                  const SizedBox(width: 6),
                  _buildMitraFilterChip(
                    3,
                    'Pesanan Siap Dijemput (${DummyData.sampleOrders.where((o) => o.isReadyPickup).length})',
                  ),
                  const SizedBox(width: 6),
                  _buildMitraFilterChip(
                    4,
                    'Selesai (${DummyData.completedOrders.length})',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),

            ..._getFilteredOrdersForMitra().map((order) {
              final isOrderCompleted = order.isCompleted;

              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: isOrderCompleted
                        ? Colors.green.shade200
                        : AppColors.divider,
                  ),
                ),
                child: ListTile(
                  leading: ClipRRect(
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
                            decoration: BoxDecoration(
                              color: isOrderCompleted
                                  ? Colors.green.shade50
                                  : AppColors.forestPill,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              isOrderCompleted
                                  ? Icons.check_circle
                                  : Icons.qr_code_2,
                              color: isOrderCompleted
                                  ? const Color(0xFF2E7D32)
                                  : AppColors.primary,
                            ),
                          ),
                  ),
                  title: Row(
                    children: [
                      Text(
                        order.id,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: isOrderCompleted
                              ? Colors.green.shade100
                              : (order.isReadyPickup
                                    ? Colors.blue.shade100
                                    : (order.isPreparing
                                          ? Colors.orange.shade100
                                          : Colors.green.shade50)),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                            color: isOrderCompleted
                                ? Colors.green.shade200
                                : (order.isReadyPickup
                                      ? Colors.blue.shade200
                                      : (order.isPreparing
                                            ? Colors.orange.shade200
                                            : Colors.green.shade200)),
                          ),
                        ),
                        child: Text(
                          isOrderCompleted
                              ? 'SELESAI'
                              : (order.isReadyPickup
                                    ? 'SIAP DIJEMPUT'
                                    : (order.isPreparing
                                          ? 'DISIAPKAN'
                                          : (order.isRented
                                                ? 'SEDANG DISEWA'
                                                : 'PESANAN DIBUAT'))),
                          style: TextStyle(
                            fontSize: 9,
                            color: isOrderCompleted
                                ? const Color(0xFF1B5E20)
                                : (order.isReadyPickup
                                      ? const Color(0xFF0D47A1)
                                      : (order.isPreparing
                                            ? const Color(0xFFBF360C)
                                            : Colors.green.shade800)),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  subtitle: Text(
                    'Penyewa: ${order.customerName}\nItem: ${order.itemName}${order.completedAt != null ? '\nSelesai: ${order.completedAt}' : ''}',
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  trailing: ElevatedButton(
                    onPressed: () => _verifyOrder(order),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isOrderCompleted
                          ? const Color(0xFF2E7D32)
                          : AppColors.primary,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      isOrderCompleted ? 'Lihat Bukti' : 'Kelola / Serah',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildMitraFilterChip(int index, String label) {
    final isSelected = _filterIndex == index;
    return ChoiceChip(
      label: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          color: isSelected ? Colors.white : AppColors.textPrimary,
        ),
      ),
      selected: isSelected,
      selectedColor: Colors.black87,
      backgroundColor: Colors.white,
      showCheckmark: false,
      onSelected: (val) {
        if (val) setState(() => _filterIndex = index);
      },
    );
  }

  List<RentalOrder> _getFilteredOrdersForMitra() {
    if (_filterIndex == 1) {
      return DummyData.sampleOrders.where((o) => o.isCreated).toList();
    } else if (_filterIndex == 2) {
      return DummyData.sampleOrders.where((o) => o.isPreparing).toList();
    } else if (_filterIndex == 3) {
      return DummyData.sampleOrders.where((o) => o.isReadyPickup).toList();
    } else if (_filterIndex == 4) {
      return DummyData.completedOrders;
    }
    return DummyData.sampleOrders;
  }
}
