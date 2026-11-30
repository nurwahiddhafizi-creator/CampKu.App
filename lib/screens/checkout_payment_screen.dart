import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/camp_models.dart';
import '../theme/app_colors.dart';
import 'payment_success_screen.dart';

class CheckoutPaymentScreen extends StatefulWidget {
  final Equipment equipment;
  final int days;
  final bool includeInsurance;

  const CheckoutPaymentScreen({
    super.key,
    required this.equipment,
    this.days = 2,
    this.includeInsurance = true,
  });

  @override
  State<CheckoutPaymentScreen> createState() => _CheckoutPaymentScreenState();
}

class _CheckoutPaymentScreenState extends State<CheckoutPaymentScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late int _currentDays;
  String _selectedBank = 'BCA';
  String _selectedEwallet = 'GoPay';
  bool _isProcessing = false;

  // Nomor VA Berdasarkan Bank
  final Map<String, String> _vaNumbers = {
    'BCA': '80777 0812 3456 7890',
    'Mandiri': '88012 0812 3456 7890',
    'BRI': '12800 0812 3456 7890',
    'BNI': '98801 0812 3456 7890',
  };

  int get rentalCost => widget.equipment.pricePerDay * _currentDays;
  int get insuranceCost => widget.includeInsurance ? (15000 * _currentDays) : 0;
  int get depositCost => 50000; // Jaminan sewa standar
  int get totalAmount => rentalCost + insuranceCost + depositCost;

  @override
  void initState() {
    super.initState();
    _currentDays = widget.days;
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _processPayment(String methodName) {
    setState(() {
      _isProcessing = true;
    });

    // Simulasi respons payment gateway selama 1.5 detik
    Timer(const Duration(milliseconds: 1500), () {
      if (!mounted) return;

      final now = DateTime.now();
      final returnDate = now.add(Duration(days: _currentDays));
      final dateStr =
          '${now.day.toString().padLeft(2, '0')} Nov 2026 - ${returnDate.day.toString().padLeft(2, '0')} Nov 2026';
      final newOrderId = 'CPK-202611-${now.millisecondsSinceEpoch.toString().substring(8)}';
      final barcodeCode = 'CPK-${now.millisecondsSinceEpoch.toString().substring(5)}-MITRA';

      final timeStr =
          '${now.day.toString().padLeft(2, '0')} Nov 2026, ${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')} WIB';

      final newOrder = RentalOrder(
        id: newOrderId,
        itemName: widget.equipment.name,
        rentalPeriod: dateStr,
        duration: '$_currentDays Hari ${_currentDays - 1} Malam',
        totalPrice: totalAmount,
        status: 'Sedang Disewa',
        statusColor: const Color(0xFF2E7D32),
        icon: widget.equipment.icon,
        imageAsset: widget.equipment.imageAsset,
        paymentMethod: '$methodName (Lunas)',
        isPaid: true,
        transactionDate: timeStr,
        depositAmount: 50000,
        isDepositReturned: false,
      );

      // Simpan ke daftar transaksi aktif melalui DummyData
      DummyData.addOrder(newOrder);

      setState(() {
        _isProcessing = false;
      });

      // Pindah ke Halaman Barcode Sukses
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => PaymentSuccessScreen(
            order: newOrder,
            paymentMethodName: methodName,
            barcodeNumber: barcodeCode,
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          'Pembayaran Sewa Online',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17, color: Colors.white),
        ),
        backgroundColor: AppColors.primary,
        elevation: 0,
      ),
      body: _isProcessing
          ? _buildLoadingGateway()
          : Column(
              children: [
                // Rincian Singkat Tagihan
                Container(
                  padding: const EdgeInsets.all(16),
                  color: Colors.white,
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: widget.equipment.imageAsset != null
                                    ? Image.asset(
                                        widget.equipment.imageAsset!,
                                        width: 48,
                                        height: 48,
                                        fit: BoxFit.cover,
                                      )
                                    : Container(
                                        width: 48,
                                        height: 48,
                                        color: AppColors.forestPill,
                                        child: Icon(widget.equipment.icon, color: AppColors.primary, size: 28),
                                      ),
                              ),
                              const SizedBox(width: 10),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    widget.equipment.name,
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppColors.textPrimary),
                                  ),
                                  const SizedBox(height: 2),
                                  Row(
                                    children: [
                                      Text(
                                        'Durasi: $_currentDays Hari',
                                        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.primary),
                                      ),
                                      const SizedBox(width: 8),
                                      InkWell(
                                        onTap: _currentDays > 1 ? () => setState(() => _currentDays--) : null,
                                        child: Container(
                                          padding: const EdgeInsets.all(2),
                                          decoration: BoxDecoration(
                                            color: AppColors.forestPill,
                                            borderRadius: BorderRadius.circular(4),
                                          ),
                                          child: const Icon(Icons.remove, size: 14, color: AppColors.primary),
                                        ),
                                      ),
                                      const SizedBox(width: 6),
                                      InkWell(
                                        onTap: _currentDays < 14 ? () => setState(() => _currentDays++) : null,
                                        child: Container(
                                          padding: const EdgeInsets.all(2),
                                          decoration: BoxDecoration(
                                            color: AppColors.forestPill,
                                            borderRadius: BorderRadius.circular(4),
                                          ),
                                          child: const Icon(Icons.add, size: 14, color: AppColors.primary),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 2),
                                  const Row(
                                    children: [
                                      Icon(Icons.storefront, size: 12, color: AppColors.primary),
                                      SizedBox(width: 4),
                                      Text(
                                        'Mitra: Kaparak Outdoor Sumbar',
                                        style: TextStyle(fontSize: 10, color: AppColors.primary, fontWeight: FontWeight.bold),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              const Text('Total Tagihan', style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                              Text(
                                'Rp ${totalAmount.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]}.')}',
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.primary),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      // Rincian Itemized Biaya Berelasi
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Sewa: Rp ${rentalCost ~/ 1000}rb ($_currentDays hr)', style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                            Text('Asuransi: Rp ${insuranceCost ~/ 1000}rb', style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                            Text('Deposit: Rp ${depositCost ~/ 1000}rb', style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // Tab Pilihan Gateway
                Container(
                  color: Colors.white,
                  child: TabBar(
                    controller: _tabController,
                    labelColor: AppColors.primary,
                    unselectedLabelColor: Colors.grey,
                    indicatorColor: AppColors.primary,
                    indicatorWeight: 3,
                    tabs: const [
                      Tab(icon: Icon(Icons.qr_code_scanner), text: 'QRIS'),
                      Tab(icon: Icon(Icons.account_balance), text: 'Virtual Account'),
                      Tab(icon: Icon(Icons.phone_android), text: 'E-Wallet'),
                    ],
                  ),
                ),

                // Konten Pilihan Gateway
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      _buildQrisTab(),
                      _buildVirtualAccountTab(),
                      _buildEwalletTab(),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  // TAB 1: QRIS
  Widget _buildQrisTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.divider),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'QRIS Interoperable',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: AppColors.textPrimary),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: Colors.red.shade50,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Text(
                        '14:59 menit',
                        style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 11),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: AppColors.primary, width: 2),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Center(
                    child: Icon(Icons.qr_code_2, size: 185, color: AppColors.primaryDark),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'BCA Mobile • Mandiri Livin • GoPay • OVO • Dana • ShopeePay',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 11, color: AppColors.textSecondary),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => _processPayment('QRIS Instan'),
              icon: const Icon(Icons.check_circle_outline, color: Colors.white),
              label: const Text(
                'Saya Sudah Scan & Bayar via QRIS',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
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
  }

  // TAB 2: VIRTUAL ACCOUNT
  Widget _buildVirtualAccountTab() {
    final currentVaNumber = _vaNumbers[_selectedBank] ?? '80777 0812 3456 7890';

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Pilih Bank Tujuan:',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppColors.textPrimary),
          ),
          const SizedBox(height: 10),
          Row(
            children: ['BCA', 'Mandiri', 'BRI', 'BNI'].map((bank) {
              final isSel = _selectedBank == bank;
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: InkWell(
                    onTap: () => setState(() => _selectedBank = bank),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: isSel ? AppColors.forestPill : Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: isSel ? AppColors.primary : AppColors.divider,
                          width: isSel ? 1.5 : 1.0,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          bank,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                            color: isSel ? AppColors.primary : AppColors.textPrimary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          // Kotak Nomor VA
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.divider),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Nomor Virtual Account $_selectedBank:',
                  style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      currentVaNumber,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'monospace',
                        color: AppColors.textPrimary,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.copy, size: 18, color: AppColors.primary),
                      onPressed: () {
                        Clipboard.setData(ClipboardData(text: currentVaNumber));
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Nomor VA $_selectedBank berhasil disalin!'),
                            backgroundColor: AppColors.primary,
                          ),
                        );
                      },
                    ),
                  ],
                ),
                const Divider(height: 20, color: AppColors.divider),
                const Text(
                  'Nama Akun: CAMPMITRA - NUR WAHID HAFIZI',
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.primaryLight),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Total Tagihan: Sesuai nominal di atas tanpa biaya admin.',
                  style: TextStyle(fontSize: 11, color: AppColors.textSecondary),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => _processPayment('$_selectedBank Virtual Account'),
              icon: const Icon(Icons.payment, color: Colors.white),
              label: Text(
                'Saya Sudah Transfer ke VA $_selectedBank',
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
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
  }

  // TAB 3: E-WALLET
  Widget _buildEwalletTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Pilih Dompet Digital:',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppColors.textPrimary),
          ),
          const SizedBox(height: 10),
          Row(
            children: ['GoPay', 'OVO', 'DANA', 'ShopeePay'].map((ew) {
              final isSel = _selectedEwallet == ew;
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: InkWell(
                    onTap: () => setState(() => _selectedEwallet = ew),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: isSel ? AppColors.forestPill : Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: isSel ? AppColors.primary : AppColors.divider,
                          width: isSel ? 1.5 : 1.0,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          ew,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                            color: isSel ? AppColors.primary : AppColors.textPrimary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.divider),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Nomor Akun Terdaftar ($_selectedEwallet):',
                  style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                ),
                const SizedBox(height: 8),
                const Row(
                  children: [
                    Icon(Icons.phone_android, color: AppColors.primary, size: 20),
                    SizedBox(width: 8),
                    Text(
                      '0812-9876-5432 (Nur Wahid Hafizi)',
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  'Notifikasi otorisasi pembayaran otomatis akan dikirim ke aplikasi $_selectedEwallet di ponsel Anda.',
                  style: const TextStyle(fontSize: 11, color: AppColors.textSecondary, height: 1.3),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => _processPayment('$_selectedEwallet Instant'),
              icon: const Icon(Icons.bolt, color: Colors.white),
              label: Text(
                'Lanjutkan Pembayaran via $_selectedEwallet',
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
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
  }

  // Loading Indicator Payment Gateway
  Widget _buildLoadingGateway() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.15),
                  blurRadius: 16,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
              strokeWidth: 3.5,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Menghubungi Payment Gateway...',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
          ),
          const SizedBox(height: 6),
          const Text(
            'Memverifikasi transaksi & menerbitkan barcode mitra...',
            style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }
}

