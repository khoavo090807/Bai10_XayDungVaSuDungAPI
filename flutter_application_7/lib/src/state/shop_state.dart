import 'package:flutter/foundation.dart';

import '../models/phone.dart';
import '../services/api_client.dart';
import '../services/phone_repository.dart';

class ShopState extends ChangeNotifier {
  final PhoneRepository _repo = PhoneRepository(
    api: const ApiClient(baseUrl: 'http://10.0.2.2:5144'),
  );

  bool _loading = false;
  String? _error;
  List<Phone> _phones = const [];

  bool get loading => _loading;
  String? get error => _error;
  List<Phone> get phones => _phones;

  Future<void> load() async {
    if (_loading) return;
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _phones = await _repo.fetchPhones();
    } catch (e) {
      _error = e.toString();
      _phones = const [];
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}
