import 'package:flutter/material.dart';
import '../models/caferesto_model.dart';

class TransactionPage extends StatelessWidget {
  final Map<Menu, int> items;
  final String paymentMethod;
  final int transactionId;

  const TransactionPage({
    super.key,
    required this.items,
    required this.paymentMethod,
    required this.transactionId,
  });

  double get totalPrice {
    double total = 0;
    items.forEach((menu, qty) {
      total += menu.price * qty;
    });
    return total;
  }

  @override
  Widget build(BuildContext context) {
    final date = DateTime.now();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.brown,
        title: const Text('Struk Transaksi'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              'ID Transaksi: $transactionId',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Tanggal: ${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute}',
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.separated(
                itemCount: items.length,
                separatorBuilder: (_, __) => const Divider(),
                itemBuilder: (context, index) {
                  final menu = items.keys.elementAt(index);
                  final qty = items[menu]!;
                  return ListTile(
                    leading: Image.network(
                      menu.imageUrl ?? 'https://via.placeholder.com/100',
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                    ),
                    title: Text(menu.name),
                    subtitle: Text('Jumlah: $qty'),
                    trailing: Text('Rp ${(menu.price * qty).toStringAsFixed(0)}'),
                  );
                },
              ),
            ),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Total:', style: TextStyle(fontWeight: FontWeight.bold)),
                Text('Rp ${totalPrice.toStringAsFixed(0)}'),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Metode Pembayaran:', style: TextStyle(fontWeight: FontWeight.bold)),
                Text(paymentMethod),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.brown),
              child: const Text('Selesai', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}
