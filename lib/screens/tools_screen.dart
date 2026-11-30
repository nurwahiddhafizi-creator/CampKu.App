import 'package:flutter/material.dart';
import '../models/camp_models.dart';
import '../theme/app_colors.dart';
import 'checkout_payment_screen.dart';

class ToolsScreen extends StatefulWidget {
  const ToolsScreen({super.key});

  @override
  State<ToolsScreen> createState() => _ToolsScreenState();
}

class _ToolsScreenState extends State<ToolsScreen> {
  // State Kalkulator Sewa Berelasi
  late Equipment _selectedEquipment;
  int _rentalDays = 2;
  bool _includeInsurance = true;

  // State Checklist Packing
  final List<Map<String, dynamic>> _checklistItems = [
    {'title': 'Tenda Dome + Flysheet + Pasak', 'checked': true},
    {'title': 'Sleeping Bag Polar + Matras Foil', 'checked': true},
    {'title': 'Kompor Portable + Gas Kaleng Cadangan', 'checked': false},
    {'title': 'Cooking Set Nesting & Peralatan Makan', 'checked': true},
    {'title': 'Headlamp & Baterai Cadangan', 'checked': false},
    {'title': 'Kotak P3K & Obat-obatan Personal', 'checked': true},
    {'title': 'Jas Hujan / Ponco Outdoor', 'checked': false},
  ];

  @override
  void initState() {
    super.initState();
    _selectedEquipment = DummyData.popularEquipments.first;
  }

  int get _calculatedSubtotal => _selectedEquipment.pricePerDay * _rentalDays;
  int get _calculatedInsurance => _includeInsurance ? (15000 * _rentalDays) : 0;
  int get _calculatedDeposit => 50000;
  int get _calculatedTotal => _calculatedSubtotal + _calculatedInsurance + _calculatedDeposit;

  String get _rentalPeriodPreview {
    final now = DateTime.now();
    final returnDate = now.add(Duration(days: _rentalDays));
    return '${now.day.toString().padLeft(2, '0')} Nov 2026 - ${returnDate.day.toString().padLeft(2, '0')} Nov 2026';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          'Tools & Kalkulator Sewa',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
        ),
        backgroundColor: AppColors.primary,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Banner Status Rental Point Mitra Kaparak
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.black87,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.amber.withValues(alpha: 0.4), width: 1.2),
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    'assets/images/logo_kaparak.jpg',
                    width: 58,
                    height: 34,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Mitra Resmi: Kaparak Outdoor Sumbar',
                        style: TextStyle(color: Colors.amber, fontWeight: FontWeight.bold, fontSize: 12),
                      ),
                      Text(
                        'Basecamp Buka • Siap melayani pengambilan alat 24 jam.',
                        style: TextStyle(color: Colors.white70, fontSize: 11),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Tool 1: KALKULATOR ESTIMASI SEWA DENGAN RELASI DURASI
          Container(
            padding: const EdgeInsets.all(16),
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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Kalkulator
                const Row(
                  children: [
                    Icon(Icons.calculate, color: AppColors.primary),
                    SizedBox(width: 8),
                    Text(
                      'Kalkulator Durasi & Biaya Sewa',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                const Text(
                  'Pilih alat camping dan tentukan durasi untuk menghitung total pesanan secara otomatis.',
                  style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
                ),
                const SizedBox(height: 16),

                // Pilihan Alat Camping
                const Text(
                  '1. Pilih Alat Camping:',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.divider),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<Equipment>(
                      isExpanded: true,
                      value: _selectedEquipment,
                      items: DummyData.popularEquipments.map((eq) {
                        return DropdownMenuItem<Equipment>(
                          value: eq,
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(6),
                                child: eq.imageAsset != null
                                    ? Image.asset(
                                        eq.imageAsset!,
                                        width: 22,
                                        height: 22,
                                        fit: BoxFit.cover,
                                      )
                                    : Icon(eq.icon, size: 20, color: AppColors.primary),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  '${eq.name} (${eq.capacity})',
                                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              Text(
                                'Rp ${eq.pricePerDay ~/ 1000}rb/hr',
                                style: const TextStyle(fontSize: 12, color: AppColors.primary, fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                      onChanged: (val) {
                        if (val != null) {
                          setState(() {
                            _selectedEquipment = val;
                          });
                        }
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Pilihan Durasi Sewa Interaktif
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      '2. Tentukan Durasi Sewa:',
                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                    ),
                    Text(
                      '$_rentalDays Hari (${_rentalDays - 1} Malam)',
                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.primary),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                // Counter Durasi [-] [X Hari] [+]
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: AppColors.forestPill,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        onPressed: _rentalDays > 1 ? () => setState(() => _rentalDays--) : null,
                        icon: const Icon(Icons.remove_circle, size: 28),
                        color: AppColors.primary,
                      ),
                      Column(
                        children: [
                          Text(
                            '$_rentalDays HARI',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w900,
                              color: AppColors.primaryDark,
                            ),
                          ),
                          Text(
                            _rentalPeriodPreview,
                            style: const TextStyle(fontSize: 11, color: AppColors.primaryLight, fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                      IconButton(
                        onPressed: _rentalDays < 14 ? () => setState(() => _rentalDays++) : null,
                        icon: const Icon(Icons.add_circle, size: 28),
                        color: AppColors.primary,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),

                // Quick Preset Chips Durasi
                Wrap(
                  spacing: 6,
                  children: [
                    _buildPresetChip(1, '1 Hari (Overnight)'),
                    _buildPresetChip(2, '2H 1M (Weekend)'),
                    _buildPresetChip(3, '3H 2M (Gunung)'),
                    _buildPresetChip(4, '4H 3M (Ekspedisi)'),
                  ],
                ),
                const SizedBox(height: 12),

                // Checkbox Asuransi
                Material(
                  color: Colors.transparent,
                  child: CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                    activeColor: AppColors.primary,
                    title: Text(
                      'Proteksi Kerusakan Alat (+Rp 15.000 × $_rentalDays hari)',
                      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                    subtitle: const Text(
                      'Bebas biaya ganti rugi jika sobek ringan / frame bengkok.',
                      style: TextStyle(fontSize: 11, color: AppColors.textSecondary),
                    ),
                    value: _includeInsurance,
                    onChanged: (val) {
                      setState(() => _includeInsurance = val ?? false);
                    },
                  ),
                ),

                const Divider(height: 24, color: AppColors.divider),

                // RINCIAN KALKULASI TOTAL PESANAN YANG BERELASI
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.divider),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Biaya Sewa (${_selectedEquipment.pricePerDay ~/ 1000}rb × $_rentalDays hari):',
                            style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                          ),
                          Text(
                            'Rp ${_calculatedSubtotal.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]}.')}',
                            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                          ),
                        ],
                      ),
                      if (_includeInsurance) ...[
                        const SizedBox(height: 6),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Asuransi Alat (15rb × $_rentalDays hari):',
                              style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                            ),
                            Text(
                              'Rp ${_calculatedInsurance.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]}.')}',
                              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                            ),
                          ],
                        ),
                      ],
                      const SizedBox(height: 6),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Deposit Jaminan (Dikembalikan):',
                            style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
                          ),
                          Text(
                            'Rp ${_calculatedDeposit.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]}.')}',
                            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.accentAmber),
                          ),
                        ],
                      ),
                      const Divider(height: 16, color: AppColors.divider),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Total Pembayaran:',
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppColors.textPrimary),
                          ),
                          Text(
                            'Rp ${_calculatedTotal.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]}.')}',
                            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.primary),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // TOMBOL LANJUT KE PEMBAYARAN ONLINE DENGAN TOTAL YANG BERELASI
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CheckoutPaymentScreen(
                            equipment: _selectedEquipment,
                            days: _rentalDays,
                            includeInsurance: _includeInsurance,
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.payment, color: Colors.white),
                    label: Text(
                      'Sewa Sekarang ($_rentalDays Hari • Rp ${_calculatedTotal ~/ 1000}rb)',
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Tool 2: Checklist Packing Mendaki
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.divider),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.03),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.checklist, color: AppColors.primary),
                        SizedBox(width: 8),
                        Text(
                          'Checklist Barang Bawaan',
                          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                        ),
                      ],
                    ),
                    Text(
                      '${_checklistItems.where((i) => i['checked'] == true).length}/${_checklistItems.length} Siap',
                      style: const TextStyle(fontSize: 12, color: AppColors.primaryLight, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  'Pastikan peralatan penting di bawah sudah disewa dan siap di dalam carrier:',
                  style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
                ),
                const SizedBox(height: 10),
                ...List.generate(_checklistItems.length, (idx) {
                  final item = _checklistItems[idx];
                  return Material(
                    color: Colors.transparent,
                    child: CheckboxListTile(
                      contentPadding: EdgeInsets.zero,
                      dense: true,
                      activeColor: AppColors.primary,
                      title: Text(
                        item['title'],
                        style: TextStyle(
                          fontSize: 13,
                          decoration: item['checked'] ? TextDecoration.lineThrough : null,
                          color: item['checked'] ? AppColors.textSecondary : AppColors.textPrimary,
                        ),
                      ),
                      value: item['checked'],
                      onChanged: (val) {
                        setState(() {
                          _checklistItems[idx]['checked'] = val ?? false;
                        });
                      },
                    ),
                  );
                }),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildPresetChip(int days, String label) {
    final isSelected = _rentalDays == days;
    return ChoiceChip(
      label: Text(label, style: TextStyle(fontSize: 11, color: isSelected ? Colors.white : AppColors.textPrimary)),
      selected: isSelected,
      selectedColor: AppColors.primary,
      backgroundColor: AppColors.background,
      onSelected: (val) {
        if (val) setState(() => _rentalDays = days);
      },
      showCheckmark: false,
    );
  }
}
