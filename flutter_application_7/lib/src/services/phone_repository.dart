import '../models/phone.dart';
import 'api_client.dart';

class PhoneRepository {
  final ApiClient api;

  const PhoneRepository({required this.api});

  Future<List<Phone>> fetchPhones() async {
    final list = await api.getList('/api/DienThoai');
    return list.map((e) => Phone.fromJson(e as Map<String, dynamic>)).toList();
  }
}

