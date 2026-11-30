import 'package:flutter/material.dart';

class Equipment {
  final String id;
  final String name;
  final String category;
  final int pricePerDay;
  final double rating;
  final int rentalCount;
  final String capacity;
  final String description;
  final IconData icon;
  final String? imageAsset;

  const Equipment({
    required this.id,
    required this.name,
    required this.category,
    required this.pricePerDay,
    required this.rating,
    required this.rentalCount,
    required this.capacity,
    required this.description,
    required this.icon,
    this.imageAsset,
  });
}

enum UserRole { customer, partner }

class RentalOrder {
  final String id;
  final String itemName;
  final String rentalPeriod;
  final String duration;
  final int totalPrice;
  final String status; // 'Sedang Disewa', 'Menunggu Diambil', 'Selesai'
  final Color statusColor;
  final IconData icon;
  final String? imageAsset;
  final String customerName;
  final String customerPhone;
  final String paymentMethod;
  final bool isPaid;
  final String transactionDate;
  final String? completedAt;
  final int depositAmount;
  final bool isDepositReturned;
  final String returnCondition;

  const RentalOrder({
    required this.id,
    required this.itemName,
    required this.rentalPeriod,
    required this.duration,
    required this.totalPrice,
    required this.status,
    required this.statusColor,
    required this.icon,
    this.imageAsset,
    this.customerName = 'Nur Wahid Hafizi',
    this.customerPhone = '0812-9876-5432',
    this.paymentMethod = 'QRIS / VA Terkonfirmasi',
    this.isPaid = true,
    this.transactionDate = '04 Nov 2026, 09:30 WIB',
    this.completedAt,
    this.depositAmount = 50000,
    this.isDepositReturned = false,
    this.returnCondition = 'Peralatan Lengkap & Bersih',
  });

  String? get displayImage => imageAsset ?? DummyData.getImageForItem(itemName);

  bool get isCompleted => status == 'Pesanan Selesai' || status == 'Selesai';
  bool get isCreated => status == 'Pesanan Dibuat';
  bool get isPreparing => status == 'Pesanan Disiapkan';
  bool get isReadyPickup => status == 'Pesanan Siap Dijemput' || status == 'Menunggu Diambil';
  bool get isRented => status == 'Sedang Disewa';
  bool get isActive => !isCompleted;

  String get normalizedStatus {
    if (isCompleted) return 'Pesanan Selesai';
    if (isCreated) return 'Pesanan Dibuat';
    if (isPreparing) return 'Pesanan Disiapkan';
    if (isReadyPickup) return 'Pesanan Siap Dijemput';
    if (isRented) return 'Sedang Disewa';
    return status;
  }

  RentalOrder copyWith({
    String? id,
    String? itemName,
    String? rentalPeriod,
    String? duration,
    int? totalPrice,
    String? status,
    Color? statusColor,
    IconData? icon,
    String? imageAsset,
    String? customerName,
    String? customerPhone,
    String? paymentMethod,
    bool? isPaid,
    String? transactionDate,
    String? completedAt,
    int? depositAmount,
    bool? isDepositReturned,
    String? returnCondition,
  }) {
    return RentalOrder(
      id: id ?? this.id,
      itemName: itemName ?? this.itemName,
      rentalPeriod: rentalPeriod ?? this.rentalPeriod,
      duration: duration ?? this.duration,
      totalPrice: totalPrice ?? this.totalPrice,
      status: status ?? this.status,
      statusColor: statusColor ?? this.statusColor,
      icon: icon ?? this.icon,
      imageAsset: imageAsset ?? this.imageAsset,
      customerName: customerName ?? this.customerName,
      customerPhone: customerPhone ?? this.customerPhone,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      isPaid: isPaid ?? this.isPaid,
      transactionDate: transactionDate ?? this.transactionDate,
      completedAt: completedAt ?? this.completedAt,
      depositAmount: depositAmount ?? this.depositAmount,
      isDepositReturned: isDepositReturned ?? this.isDepositReturned,
      returnCondition: returnCondition ?? this.returnCondition,
    );
  }
}

class CampCategory {
  final String title;
  final IconData icon;

  const CampCategory({required this.title, required this.icon});
}

class PaymentMethodItem {
  final String id;
  final String name;
  final String category; // 'QRIS', 'Virtual Account', 'E-Wallet', 'Deposit'
  final String detail;
  final IconData icon;
  final bool isDefault;

  const PaymentMethodItem({
    required this.id,
    required this.name,
    required this.category,
    required this.detail,
    required this.icon,
    this.isDefault = false,
  });
}

// State Pengguna & Autentikasi Dual-Role (Pelanggan & Mitra)
class UserSession {
  static bool isLoggedIn = true;
  static UserRole role = UserRole.customer;
  static String userName = 'Nur Wahid Hafizi';
  static String userEmail = 'nurwahid.hafizi@example.com';
  static String userPhone = '0812-9876-5432';
  static const String partnerName = 'Kaparak Outdoor Sumbar';
  static String partnerStaffName = 'Rafi (Admin Kasir Toko)';
  static String partnerEmail = 'kasir@kaparakoutdoor.com';

  static bool get isPartner => role == UserRole.partner;
  static bool get isCustomer => role == UserRole.customer;

  static void switchRole(UserRole newRole) {
    role = newRole;
    if (newRole == UserRole.partner) {
      userName = 'Kaparak Outdoor (Rafi)';
      userEmail = 'kasir@kaparakoutdoor.com';
    } else {
      userName = 'Nur Wahid Hafizi';
      userEmail = 'nurwahid.hafizi@example.com';
    }
  }
}

// Sample Data untuk Aplikasi Campku
class DummyData {
  static String get userName => UserSession.userName;
  static String get userEmail => UserSession.userEmail;
  static const String userBadge = 'Explorer Terverifikasi';
  static const int campPoin = 450;
  static const int depositBalance = 350000;

  static const List<PaymentMethodItem> paymentMethods = [
    PaymentMethodItem(
      id: 'PM-01',
      name: 'Saldo Deposit Campku',
      category: 'Deposit',
      detail: 'Saldo Aktif: Rp 350.000 (Jaminan Instan)',
      icon: Icons.account_balance_wallet,
      isDefault: true,
    ),
    PaymentMethodItem(
      id: 'PM-02',
      name: 'QRIS Bebas Biaya (Semua Bank/E-Wallet)',
      category: 'QRIS',
      detail: 'Instan konfirmasi via Scan QRIS',
      icon: Icons.qr_code_scanner,
      isDefault: false,
    ),
    PaymentMethodItem(
      id: 'PM-03',
      name: 'BCA Virtual Account',
      category: 'Virtual Account',
      detail: '80777 0812 3456 789 (a.n Campku)',
      icon: Icons.account_balance,
      isDefault: false,
    ),
    PaymentMethodItem(
      id: 'PM-04',
      name: 'GoPay / OVO',
      category: 'E-Wallet',
      detail: '0812-9876-5432 (Nur Wahid Hafizi)',
      icon: Icons.phone_android,
      isDefault: false,
    ),
    PaymentMethodItem(
      id: 'PM-05',
      name: 'Bayar Tunai di Basecamp',
      category: 'Tunai',
      detail: 'Bayar saat serah terima alat',
      icon: Icons.storefront,
      isDefault: false,
    ),
  ];

  static const List<CampCategory> categories = [
    CampCategory(title: 'Semua', icon: Icons.explore),
    CampCategory(title: 'Tenda', icon: Icons.holiday_village),
    CampCategory(title: 'Carrier', icon: Icons.backpack),
    CampCategory(title: 'Sleeping', icon: Icons.bed),
    CampCategory(title: 'Masak', icon: Icons.outdoor_grill),
    CampCategory(title: 'Lampu', icon: Icons.lightbulb_outline),
  ];

  static String? getImageForItem(String itemName) {
    final lower = itemName.toLowerCase();
    if (lower.contains('tenda') || lower.contains('arpenaz')) {
      return 'assets/images/tenda_arpenaz.jpg';
    } else if (lower.contains('carrier') || lower.contains('deuter')) {
      return 'assets/images/carrier_deuter.jpg';
    } else if (lower.contains('sleeping') || lower.contains('eiger') || lower.contains('polar')) {
      return 'assets/images/sleeping_bag.jpg';
    } else if (lower.contains('lampu') || lower.contains('lentera') || lower.contains('led')) {
      return 'assets/images/lentera_camping.jpg';
    }
    return null;
  }

  static const List<Equipment> popularEquipments = [
    Equipment(
      id: 'CMP-01',
      name: 'Tenda Dome Arpenaz 4.1',
      category: 'Tenda',
      pricePerDay: 55000,
      rating: 4.9,
      rentalCount: 142,
      capacity: '4 Orang',
      description: 'Tenda double-layer anti badai & hujan lebat dengan ventilasi optimal.',
      icon: Icons.holiday_village,
      imageAsset: 'assets/images/tenda_arpenaz.jpg',
    ),
    Equipment(
      id: 'CMP-02',
      name: 'Carrier Deuter Aircontact 65+10',
      category: 'Carrier',
      pricePerDay: 45000,
      rating: 4.8,
      rentalCount: 98,
      capacity: '75 Liter',
      description:
          'Sistem punggung empuk ergonomis dan distribusi beban sempurna.',
      icon: Icons.backpack,
      imageAsset: 'assets/images/carrier_deuter.jpg',
    ),
    Equipment(
      id: 'CMP-03',
      name: 'Sleeping Bag Polar Eiger Alpine',
      category: 'Sleeping',
      pricePerDay: 20000,
      rating: 4.7,
      rentalCount: 215,
      capacity: '1 Orang',
      description:
          'Menjaga kehangatan hingga suhu 5°C, bahan luar water-resistant.',
      icon: Icons.bed,
      imageAsset: 'assets/images/sleeping_bag.jpg',
    ),
    Equipment(
      id: 'CMP-04',
      name: 'Kompor Ultralight Kovar + Nesting',
      category: 'Masak',
      pricePerDay: 25000,
      rating: 4.9,
      rentalCount: 180,
      capacity: 'Paket Lengkap',
      description:
          'Dilengkapi pemantik elektrik dan nesting aluminium 3 susun.',
      icon: Icons.outdoor_grill,
    ),
    Equipment(
      id: 'CMP-05',
      name: 'Lentera Tenda LED Solar Recharge',
      category: 'Lampu',
      pricePerDay: 15000,
      rating: 4.8,
      rentalCount: 87,
      capacity: '500 Lumens',
      description:
          'Baterai tahan 24 jam dengan opsi pengisian tenaga surya & USB.',
      icon: Icons.lightbulb,
      imageAsset: 'assets/images/lentera_camping.jpg',
    ),
  ];

  static List<RentalOrder> sampleOrders = [
    RentalOrder(
      id: 'CPK-202611-15',
      itemName: 'Lentera Tenda LED Solar Recharge',
      rentalPeriod: '25 Nov 2026 - 27 Nov 2026',
      duration: '3 Hari 2 Malam',
      totalPrice: 45000,
      status: 'Pesanan Dibuat',
      statusColor: const Color(0xFF00897B),
      icon: Icons.lightbulb,
      imageAsset: 'assets/images/lentera_camping.jpg',
      customerName: 'Nur Wahid Hafizi',
      customerPhone: '0812-9876-5432',
      paymentMethod: 'QRIS Instan (Lunas)',
      isPaid: true,
      transactionDate: '25 Nov 2026, 09:15 WIB',
      depositAmount: 50000,
      isDepositReturned: false,
    ),
    RentalOrder(
      id: 'CPK-202611-12',
      itemName: 'Kompor Ultralight Kovar + Nesting',
      rentalPeriod: '25 Nov 2026 - 28 Nov 2026',
      duration: '4 Hari 3 Malam',
      totalPrice: 100000,
      status: 'Pesanan Disiapkan',
      statusColor: const Color(0xFFE65100),
      icon: Icons.outdoor_grill,
      customerName: 'Nur Wahid Hafizi',
      customerPhone: '0812-9876-5432',
      paymentMethod: 'BCA Virtual Account (Lunas)',
      isPaid: true,
      transactionDate: '24 Nov 2026, 16:30 WIB',
      depositAmount: 50000,
      isDepositReturned: false,
    ),
    RentalOrder(
      id: 'CPK-202611-10',
      itemName: 'Sleeping Bag Polar Eiger Alpine',
      rentalPeriod: '24 Nov 2026 - 26 Nov 2026',
      duration: '3 Hari 2 Malam',
      totalPrice: 60000,
      status: 'Pesanan Siap Dijemput',
      statusColor: const Color(0xFF1E88E5),
      icon: Icons.bed,
      imageAsset: 'assets/images/sleeping_bag.jpg',
      customerName: 'Nur Wahid Hafizi',
      customerPhone: '0812-9876-5432',
      paymentMethod: 'GoPay Instant (Lunas)',
      isPaid: true,
      transactionDate: '24 Nov 2026, 11:20 WIB',
      depositAmount: 50000,
      isDepositReturned: false,
    ),
    RentalOrder(
      id: 'CPK-202611-09',
      itemName: 'Tenda Dome Arpenaz 4.1 + Matras',
      rentalPeriod: '04 Nov 2026 - 06 Nov 2026',
      duration: '3 Hari 2 Malam',
      totalPrice: 165000,
      status: 'Sedang Disewa',
      statusColor: const Color(0xFF2E7D32),
      icon: Icons.holiday_village,
      imageAsset: 'assets/images/tenda_arpenaz.jpg',
      customerName: 'Nur Wahid Hafizi',
      customerPhone: '0812-9876-5432',
      paymentMethod: 'BCA Virtual Account (Lunas)',
      isPaid: true,
      transactionDate: '04 Nov 2026, 09:30 WIB',
      depositAmount: 50000,
      isDepositReturned: false,
    ),
    RentalOrder(
      id: 'CPK-202611-02',
      itemName: 'Carrier Deuter 65+10L & Trekking Pole',
      rentalPeriod: '28 Okt 2026 - 30 Okt 2026',
      duration: '3 Hari 2 Malam',
      totalPrice: 135000,
      status: 'Pesanan Selesai',
      statusColor: const Color(0xFF2E7D32),
      icon: Icons.backpack,
      imageAsset: 'assets/images/carrier_deuter.jpg',
      customerName: 'Nur Wahid Hafizi',
      customerPhone: '0812-9876-5432',
      paymentMethod: 'QRIS Instan (Lunas)',
      isPaid: true,
      transactionDate: '28 Okt 2026, 14:15 WIB',
      completedAt: '30 Okt 2026, 17:00 WIB',
      depositAmount: 50000,
      isDepositReturned: true,
      returnCondition: 'Peralatan Lengkap, Bersih & Terverifikasi',
    ),
    RentalOrder(
      id: 'CPK-202610-18',
      itemName: 'Cooking Set Nesting & Kompor Portable',
      rentalPeriod: '15 Okt 2026 - 17 Okt 2026',
      duration: '2 Hari 1 Malam',
      totalPrice: 50000,
      status: 'Pesanan Selesai',
      statusColor: const Color(0xFF2E7D32),
      icon: Icons.outdoor_grill,
      customerName: 'Nur Wahid Hafizi',
      customerPhone: '0812-9876-5432',
      paymentMethod: 'GoPay Instant (Lunas)',
      isPaid: true,
      transactionDate: '15 Okt 2026, 10:00 WIB',
      completedAt: '17 Okt 2026, 16:30 WIB',
      depositAmount: 50000,
      isDepositReturned: true,
      returnCondition: 'Kondisi Baik & Bersih',
    ),
  ];

  static final ValueNotifier<int> ordersNotifier = ValueNotifier<int>(0);
  static void notifyOrdersChanged() {
    ordersNotifier.value++;
  }

  static List<RentalOrder> get allOrders => List.unmodifiable(sampleOrders);

  static List<RentalOrder> get activeOrders =>
      sampleOrders.where((o) => o.isActive).toList();

  static List<RentalOrder> get completedOrders =>
      sampleOrders.where((o) => o.isCompleted).toList();

  static void addOrder(RentalOrder order) {
    sampleOrders.insert(0, order);
    notifyOrdersChanged();
  }

  static bool completeOrder(String orderId, {String? condition}) {
    return updateOrderStatus(orderId, 'Selesai', condition: condition);
  }

  static bool updateOrderStatus(String orderId, String newStatus, {String? condition}) {
    final index = sampleOrders.indexWhere((o) => o.id.toLowerCase() == orderId.toLowerCase());
    if (index != -1) {
      Color statusColor;
      if (newStatus == 'Pesanan Selesai' || newStatus == 'Selesai') {
        statusColor = const Color(0xFF2E7D32);
      } else if (newStatus == 'Pesanan Siap Dijemput' || newStatus == 'Siap Diambil' || newStatus == 'Menunggu Diambil') {
        statusColor = const Color(0xFF1E88E5);
      } else if (newStatus == 'Pesanan Disiapkan') {
        statusColor = const Color(0xFFE65100);
      } else if (newStatus == 'Pesanan Dibuat') {
        statusColor = const Color(0xFF00897B);
      } else if (newStatus == 'Sedang Disewa') {
        statusColor = const Color(0xFF2E7D32);
      } else {
        statusColor = const Color(0xFF2E7D32);
      }

      final now = DateTime.now();
      final timeStr =
          '${now.day.toString().padLeft(2, '0')} Nov 2026, ${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')} WIB';
      final isCompletedStatus = (newStatus == 'Pesanan Selesai' || newStatus == 'Selesai');

      sampleOrders[index] = sampleOrders[index].copyWith(
        status: newStatus,
        statusColor: statusColor,
        completedAt: isCompletedStatus ? (sampleOrders[index].completedAt ?? timeStr) : null,
        isDepositReturned: isCompletedStatus ? true : sampleOrders[index].isDepositReturned,
        returnCondition: condition ?? sampleOrders[index].returnCondition,
      );
      notifyOrdersChanged();
      return true;
    }
    return false;
  }
}
