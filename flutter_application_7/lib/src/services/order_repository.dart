import '../state/cart_state.dart';
import 'api_client.dart';

class OrderRepository {
  final ApiClient api;

  const OrderRepository({required this.api});

  Future<int> createOrder({
    required int userId,
    required List<CartLine> lines,
  }) async {
    final res = await api.postJson('/api/HoaDon', {
      'userId': userId,
      'items': [
        for (final l in lines)
          {'maDt': l.phone.id, 'quantity': l.quantity}
      ],
    });
    final id = res['maHd'] ?? res['MaHd'] ?? res['orderId'];
    if (id is int) return id;
    throw Exception('Invalid response');
  }
}

