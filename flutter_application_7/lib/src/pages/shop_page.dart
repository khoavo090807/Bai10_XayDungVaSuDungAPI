import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/phone.dart';
import '../state/cart_state.dart';
import '../state/shop_state.dart';
import '../ui/app_drawer.dart';

class ShopPage extends StatefulWidget {
  const ShopPage({super.key});

  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ShopState>().load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartState>();
    final shop = context.watch<ShopState>();

    return Scaffold(
      drawer: const AppDrawer(),
      appBar: AppBar(
        title: const Text('Cửa hàng điện thoại'),
        actions: [
          IconButton(
            tooltip: 'Giỏ hàng',
            icon: Badge(
              isLabelVisible: cart.totalItems > 0,
              label: Text('${cart.totalItems}'),
              child: const Icon(Icons.shopping_cart),
            ),
            onPressed: () {
              Navigator.of(context).pushNamed('/cart');
            },
          ),
        ],
      ),
      body: _Body(shop: shop),
    );
  }
}

class _Body extends StatelessWidget {
  final ShopState shop;

  const _Body({required this.shop});

  @override
  Widget build(BuildContext context) {
    if (shop.loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (shop.error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Không tải được sản phẩm.\n${shop.error}',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: () => context.read<ShopState>().load(),
                child: const Text('Tải lại'),
              ),
            ],
          ),
        ),
      );
    }
    final phones = shop.phones;
    if (phones.isEmpty) {
      return const Center(child: Text('Chưa có sản phẩm'));
    }

    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        const Padding(
          padding: EdgeInsets.only(bottom: 8),
          child: Text('Chọn sản phẩm bạn muốn sử dụng'),
        ),
        ...phones.map((p) => _PhoneCard(phone: p)),
        const SizedBox(height: 8),
        const Center(
          child: Text(
            'Sản phẩm được lựa chọn nhiều nhất',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}

class _PhoneCard extends StatelessWidget {
  final Phone phone;

  const _PhoneCard({required this.phone});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartState>();
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Container(
                width: 96,
                height: 96,
                color: Colors.black12,
                child: phone.imageUrl == null || phone.imageUrl!.isEmpty
                    ? const Icon(Icons.phone_android, size: 42)
                    : Image.network(phone.imageUrl!, fit: BoxFit.cover),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    phone.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    phone.description ?? '',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.black54),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '${phone.price}',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            FloatingActionButton.small(
              heroTag: 'add_${phone.id}',
              onPressed: () async {
                final ok = await showDialog<bool>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: const Text('Xác nhận'),
                    content: const Text('Bạn có thêm sản phẩm vào Giỏ hàng'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(ctx).pop(false),
                        child: const Text('Không'),
                      ),
                      TextButton(
                        onPressed: () => Navigator.of(ctx).pop(true),
                        child: const Text('Đồng ý'),
                      ),
                    ],
                  ),
                );
                if (ok == true) cart.add(phone);
              },
              child: Icon(cart.contains(phone) ? Icons.check : Icons.add),
            ),
          ],
        ),
      ),
    );
  }
}
