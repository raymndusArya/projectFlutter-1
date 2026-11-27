import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:belajar_flutter1/models/users_models.dart';

class UserController extends GetxController {
  var users = <Users>[].obs;
  var isLoading = true.obs;
  var errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchUsers();
  }

  Future<void> fetchUsers() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final response = await http.get(
        Uri.parse('https://jsonplaceholder.typicode.com/users'),
      );

      if (response.statusCode == 200) {
        users.value = usersFromJson(response.body);
      } else {
        errorMessage.value = 'Gagal memuat data (${response.statusCode})';
      }
    } catch (e) {
      errorMessage.value = 'Terjadi kesalahan: $e';
    } finally {
      isLoading.value = false;
    }
  }
}