import 'package:flutter/material.dart';

import '../models/camp_models.dart';
import '../theme/app_colors.dart';
import 'auth/login_screen.dart';
import 'mitra/mitra_scan_screen.dart';
import 'payment_methods_screen.dart';
import 'main_navigation_screen.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: DummyData.ordersNotifier,
      builder: (context, _, __) {
        final isMitra = UserSession.isPartner;

        return Scaffold(
          backgroundColor: AppColors.background,
          body: CustomScrollView(
            slivers: [
              // Header Profil dengan Tema Forest Green / Mitra Dark
              SliverToBoxAdapter(
                child: Container(
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top + 20,
                left: 20,
                right: 20,
                bottom: 24,
              ),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isMitra
                      ? [Colors.black, const Color(0xFF1E261E)]
                      : [AppColors.primaryDark, AppColors.primary],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                borderRadius: const BorderRadius.vertical(
                  bottom: Radius.circular(32),
                ),
              ),
              child: Column(
                children: [
                  Text(
                    isMitra ? 'Portal Profil Mitra Toko' : 'Profil Pengguna Campku',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 18),
                  // Avatar
                  Stack(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: CircleAvatar(
                          radius: 42,
                          backgroundColor: isMitra ? Colors.black87 : AppColors.primaryLight,
                          child: isMitra
                              ? ClipRRect(
                                  borderRadius: BorderRadius.circular(40),
                                  child: Image.asset(
                                    'assets/images/logo_kaparak.jpg',
                                    width: 70,
                                    height: 70,
                                    fit: BoxFit.cover,
                                  ),
                                )
                              : const Text(
                                  'NW',
                                  style: TextStyle(
                                    fontSize: 28,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 4,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: isMitra ? Colors.amber : Colors.green,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            isMitra ? Icons.store : Icons.check,
                            size: 14,
                            color: isMitra ? Colors.black : Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Nama Akun
                  Text(
                    DummyData.userName,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    DummyData.userEmail,
                    style: const TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                  const SizedBox(height: 10),

                  // Badge Terverifikasi
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white24),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.verified, size: 14, color: isMitra ? Colors.amber : Colors.amber),
                        const SizedBox(width: 6),
                        Text(
                          isMitra ? 'Mitra Toko Terverifikasi (Kasir Store)' : 'KTP Terverifikasi (Penyewa Sah)',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),

                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.25),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: Image.asset(
                            'assets/images/logo_kaparak.jpg',
                            height: 18,
                            width: 32,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          isMitra
                              ? 'Official Partner Hub: Sumatera Barat'
                              : 'Mitra Basecamp: Kaparak Outdoor Sumbar',
                          style: const TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Stat Card (Sewa, Poin, Jaminan atau Statistik Toko)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 16,
                  horizontal: 12,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 10,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: isMitra
                      ? [
                          _buildStatItem(
                            '${DummyData.activeOrders.length}x',
                            'Menunggu Scan',
                            Icons.qr_code_scanner,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => const MitraScanScreen()),
                              );
                            },
                          ),
                          Container(height: 35, width: 1, color: AppColors.divider),
                          _buildStatItem(
                            '${DummyData.completedOrders.length}x',
                            'Selesai Sewa',
                            Icons.task_alt,
                            onTap: () {
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const MainNavigationScreen(initialIndex: 1, initialOrderTabIndex: 2),
                                ),
                                (route) => false,
                              );
                            },
                          ),
                          Container(height: 35, width: 1, color: AppColors.divider),
                          _buildStatItem(
                            'Rp ${(DummyData.sampleOrders.fold<int>(0, (sum, o) => sum + o.totalPrice) / 1000).toStringAsFixed(0)}rb',
                            'Omset Lunas',
                            Icons.payments_outlined,
                            onTap: () {
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const MainNavigationScreen(initialIndex: 1, initialOrderTabIndex: 2),
                                ),
                                (route) => false,
                              );
                            },
                          ),
                        ]
                      : [
                          _buildStatItem(
                            '${DummyData.activeOrders.length} Aktif',
                            'Sewa Berjalan',
                            Icons.hiking,
                            onTap: () {
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const MainNavigationScreen(initialIndex: 1, initialOrderTabIndex: 1),
                                ),
                                (route) => false,
                              );
                            },
                          ),
                          Container(height: 35, width: 1, color: AppColors.divider),
                          _buildStatItem(
                            '${DummyData.completedOrders.length} Selesai',
                            'Riwayat Sukses',
                            Icons.task_alt,
                            onTap: () {
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const MainNavigationScreen(initialIndex: 1, initialOrderTabIndex: 2),
                                ),
                                (route) => false,
                              );
                            },
                          ),
                          Container(height: 35, width: 1, color: AppColors.divider),
                          _buildStatItem(
                            '${DummyData.campPoin}',
                            'CampPoin',
                            Icons.military_tech,
                          ),
                        ],
                ),
              ),
            ),
          ),

          // Menu Options
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                if (isMitra) ...[
                  // MENU KHUSUS MITRA
                  _buildMenuSection(
                    title: 'Operasional Kasir & Toko Mitra',
                    items: [
                      _buildMenuItem(
                        icon: Icons.qr_code_scanner,
                        title: 'Scan Barcode Pelanggan',
                        subtitle: 'Cek transaksi lunas & serah terima barang',
                        iconColor: Colors.amber.shade800,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const MitraScanScreen()),
                          );
                        },
                      ),
                      _buildMenuItem(
                        icon: Icons.task_alt,
                        title: 'Daftar Transaksi Selesai & Omset',
                        subtitle: '${DummyData.completedOrders.length} pengembalian alat selesai diverifikasi kasir',
                        iconColor: const Color(0xFF2E7D32),
                        onTap: () {
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const MainNavigationScreen(initialIndex: 1, initialOrderTabIndex: 2),
                            ),
                            (route) => false,
                          );
                        },
                      ),
                      _buildMenuItem(
                        icon: Icons.receipt_long,
                        title: 'Antrean Transaksi Lunas',
                        subtitle: 'Daftar penyewa yang sudah bayar terkonfirmasi',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const MitraScanScreen()),
                          );
                        },
                      ),
                      _buildMenuItem(
                        icon: Icons.inventory_2_outlined,
                        title: 'Inventaris Stok Alat Kaparak',
                        subtitle: 'Tenda Dome, Carrier, Kompor, Sleeping Bag',
                        onTap: () {},
                      ),
                    ],
                  ),
                ] else ...[
                  // MENU PELANGGAN
                  _buildMenuSection(
                    title: 'Data & Keanggotaan Penyewa',
                    items: [
                      _buildMenuItem(
                        icon: Icons.task_alt,
                        title: 'Riwayat Pesanan & Sewa Selesai',
                        subtitle: '${DummyData.completedOrders.length} transaksi selesai (Lunas & Terverifikasi)',
                        iconColor: const Color(0xFF2E7D32),
                        onTap: () {
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const MainNavigationScreen(initialIndex: 1, initialOrderTabIndex: 2),
                            ),
                            (route) => false,
                          );
                        },
                      ),
                      _buildMenuItem(
                        icon: Icons.badge_outlined,
                        title: 'Identitas KYC & Jaminan Sewa',
                        subtitle: 'Status: Terverifikasi',
                        onTap: () {},
                      ),
                      _buildMenuItem(
                        icon: Icons.account_balance_wallet_outlined,
                        title: 'Saldo Deposit & Pembayaran',
                        subtitle: 'Kelola uang jaminan sewa & metode bayar',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const PaymentMethodsScreen(),
                            ),
                          );
                        },
                      ),
                      _buildMenuItem(
                        icon: Icons.location_on_outlined,
                        title: 'Alamat Pengantaran / Basecamp Favorit',
                        subtitle: 'Basecamp Kaparak: Padang & Bukittinggi',
                        onTap: () {},
                      ),
                    ],
                  ),
                ],
                const SizedBox(height: 14),

                _buildMenuSection(
                  title: 'Akses & Beralih Peran (2 Aktor)',
                  items: [
                    _buildMenuItem(
                      icon: isMitra ? Icons.person : Icons.storefront,
                      title: isMitra ? 'Beralih ke Akun Pelanggan (Nur Wahid)' : 'Beralih ke Akun Mitra (Kaparak Kasir)',
                      subtitle: isMitra ? 'Lihat tampilan dari sisi penyewa' : 'Buka mode scanner kasir toko',
                      iconColor: isMitra ? AppColors.primary : Colors.amber.shade800,
                      onTap: () {
                        UserSession.switchRole(isMitra ? UserRole.customer : UserRole.partner);
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (context) => const MainNavigationScreen()),
                          (route) => false,
                        );
                      },
                    ),
                    _buildMenuItem(
                      icon: Icons.switch_account_outlined,
                      title: 'Halaman Login 2 Aktor',
                      subtitle: 'Buka form login Pelanggan & Mitra',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const LoginScreen()),
                        );
                      },
                    ),
                    _buildMenuItem(
                      icon: Icons.logout,
                      title: 'Keluar dari Akun (Logout)',
                      subtitle: 'Keluar dari sesi ${DummyData.userName}',
                      iconColor: Colors.redAccent,
                      titleColor: Colors.redAccent,
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (ctx) => AlertDialog(
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                            title: const Text('Konfirmasi Logout', style: TextStyle(fontWeight: FontWeight.bold)),
                            content: Text('Apakah Anda yakin ingin keluar dari akun ${DummyData.userName}?'),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(ctx),
                                child: const Text('Batal', style: TextStyle(color: Colors.grey)),
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  Navigator.pop(ctx);
                                  UserSession.isLoggedIn = false;
                                  Navigator.pushAndRemoveUntil(
                                    context,
                                    MaterialPageRoute(builder: (context) => const LoginScreen()),
                                    (route) => false,
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.redAccent,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                ),
                                child: const Text('Keluar', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 32),
              ]),
            ),
          ),
        ],
      ),
    );
      },
    );
  }

  Widget _buildStatItem(String value, String label, IconData icon, {VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
        child: Column(
          children: [
            Icon(icon, color: AppColors.primary, size: 22),
            const SizedBox(height: 6),
            Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(fontSize: 10, color: AppColors.textSecondary),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuSection({
    required String title,
    required List<Widget> items,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
            child: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 13,
                color: AppColors.textSecondary,
                letterSpacing: 0.5,
              ),
            ),
          ),
          ...items,
        ],
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    Color iconColor = AppColors.primary,
    Color titleColor = AppColors.textPrimary,
  }) {
    return Material(
      color: Colors.transparent,
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: iconColor.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: iconColor, size: 20),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
            color: titleColor,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 14,
          color: Colors.grey,
        ),
        onTap: onTap,
      ),
    );
  }
}
