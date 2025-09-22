import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/cart.dart';

class CartsScreen extends StatefulWidget {
  @override
  _CartsScreenState createState() => _CartsScreenState();
}

class _CartsScreenState extends State<CartsScreen> {
  final ApiService _api = ApiService();
  late Future<List<Cart>> _futureCarts;

  @override
  void initState() {
    super.initState();
    _futureCarts = _api.fetchCarts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Carts')),
      body: Container(
        color: Theme.of(context).scaffoldBackgroundColor,
        child: FutureBuilder<List<Cart>>(
          future: _futureCarts,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
            if (snapshot.hasError) return Center(child: Text('Error: ${snapshot.error}'));
            if (!snapshot.hasData || snapshot.data!.isEmpty) return const Center(child: Text('No carts'));

            final carts = snapshot.data!;
            return ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: carts.length,
              separatorBuilder: (_, __) => const SizedBox(height: 14),
              itemBuilder: (context, i) {
                final c = carts[i];
                return Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: ExpansionTile(
                    title: Text("Cart #${c.id}", style: const TextStyle(fontWeight: FontWeight.bold)),
                    children: c.products.map((p) => ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(p.thumbnail, width: 44, height: 44, fit: BoxFit.cover),
                      ),
                      title: Text(p.title),
                      subtitle: Text("Qty: ${p.quantity} • \$${p.price}"),
                      trailing: Text("Total: \$${p.total}", style: const TextStyle(color: Colors.teal, fontWeight: FontWeight.bold)),
                    )).toList(),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
