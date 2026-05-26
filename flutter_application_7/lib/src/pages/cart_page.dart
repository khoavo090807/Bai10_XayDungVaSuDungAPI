import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../services/api_client.dart';
import '../services/order_repository.dart';
import '../state/cart_state.dart';
import '../ui/app_drawer.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartState>();
    final lines = cart.lines;
    final orderRepo = OrderRepository(
      api: const ApiClient(baseUrl: 'http://10.0.2.2:5144'),
    );
    final totalAmount = cart.totalAmount;

    return Scaffold(
      drawer: const AppDrawer(),
      appBar: AppBar(
        title: const Text('Giỏ hàng của bạn'),
      ),
      body: lines.isEmpty
          ? const _EmptyCart()
          : ListView(
              padding: const EdgeInsets.all(12),
              children: [
                const Center(
                  child: Text(
                    'Giỏ hàng của bạn',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                const SizedBox(height: 8),
                ...lines.map((l) => _CartLineTile(line: l)),
                const SizedBox(height: 24),
                Center(
                  child: Text(
                    'Tổng tiền: $totalAmount',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
                const SizedBox(height: 12),
                Center(
                  child: FilledButton(
                    onPressed: () async {
                      final ok = await showDialog<bool>(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          title: const Text('Thanh toán'),
                          content: const Text('Bạn đã thanh toán xong giỏ hàng'),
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
                      if (ok == true) {
                        try {
                          await orderRepo.createOrder(userId: 1, lines: lines);
                          cart.clear();
                        } catch (e) {
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Không lưu được hóa đơn. Vẫn thanh toán trên app.\n$e',
                                ),
                              ),
                            );
                            cart.clear();
                          }
                        }
                      }
                    },
                    child: const Text('Thanh toán'),
                  ),
                ),
                const SizedBox(height: 10),
                Center(
                  child: TextButton(
                    onPressed: () {
                      Navigator.of(context).pushReplacementNamed('/shop');
                    },
                    child: const Text('Mua thêm'),
                  ),
                ),
              ],
            ),
    );
  }
}

class _EmptyCart extends StatelessWidget {
  const _EmptyCart();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Bạn chưa có sản phẩm nào trong giỏ hàng'),
            const SizedBox(height: 18),
            FilledButton(
              onPressed: () {
                Navigator.of(context).pushReplacementNamed('/shop');
              },
              child: const Text('Mua ngay'),
            ),
          ],
        ),
      ),
    );
  }
}

class _CartLineTile extends StatelessWidget {
  final CartLine line;

  const _CartLineTile({required this.line});

  @override
  Widget build(BuildContext context) {
    final cart = context.read<CartState>();
    final unit = line.phone.price;
    final qty = line.quantity;
    final subtotal = unit * qty;
    return ListTile(
      title: Text(line.phone.name),
      subtitle: Text('Đơn giá: $unit  |  SL: $qty  |  Thành tiền: $subtotal'),
      trailing: IconButton(
        icon: const Icon(Icons.delete),
        onPressed: () async {
          final ok = await showDialog<bool>(
            context: context,
            builder: (ctx) => AlertDialog(
              title: const Text('Xác nhận'),
              content: const Text('Bạn muốn loại bỏ sản phẩm này khỏi giỏ hàng'),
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
          if (ok == true) cart.remove(line.phone);
        },
      ),
    );
  }
}
