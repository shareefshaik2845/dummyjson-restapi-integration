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
      appBar: AppBar(title: Text('Carts')),
      body: FutureBuilder<List<Cart>>(
        future: _futureCarts,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) return Center(child: CircularProgressIndicator());
          if (snapshot.hasError) return Center(child: Text('Error: ${snapshot.error}'));
          if (!snapshot.hasData || snapshot.data!.isEmpty) return Center(child: Text('No carts'));

          final carts = snapshot.data!;
          return ListView.builder(
            itemCount: carts.length,
            itemBuilder: (context, i) {
              final c = carts[i];
              return ExpansionTile(
                title: Text("Cart #${c.id}"),
                children: c.products.map((p) => ListTile(
                  leading: Image.network(p.thumbnail, width: 40, height: 40),
                  title: Text(p.title),
                  subtitle: Text("Qty: ${p.quantity} • \$${p.price}"),
                  trailing: Text("Total: \$${p.total}"),
                )).toList(),
              );
            },
          );
        },
      ),
    );
  }
}
