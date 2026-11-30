import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifikasi Pesanan'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: ListView(
        children: [
          _buildNotificationItem(
            title: 'Pesanan Dibuat',
            message: 'Pesanan Anda #12345 telah berhasil dibuat.',
            time: '10:00 AM',
          ),
          _buildNotificationItem(
            title: 'Pesanan Diproses',
            message:
                'Mitra Kaparak Outdoor Sumbar sedang menyiapkan pesanan Anda.',
            time: '10:30 AM',
          ),
          _buildNotificationItem(
            title: 'Siap Diambil',
            message: 'Pesanan Anda sudah siap. Silakan datang ke toko.',
            time: '11:00 AM',
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationItem({
    required String title,
    required String message,
    required String time,
  }) {
    return ListTile(
      leading: const CircleAvatar(
        backgroundColor: AppColors.primary,
        child: Icon(Icons.receipt_long, color: Colors.white),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(message),
      trailing: Text(
        time,
        style: const TextStyle(fontSize: 12, color: Colors.grey),
      ),
    );
  }
}
