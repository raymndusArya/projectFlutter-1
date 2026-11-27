import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:belajar_flutter1/controllers/users_controller.dart';
import 'package:belajar_flutter1/pages/detail_users_page.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final userController = Get.put(UserController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Home Page'),
        centerTitle: true,
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Obx(() {
        if (userController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (userController.errorMessage.isNotEmpty) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  userController.errorMessage.value,
                  style: const TextStyle(color: Colors.white),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: userController.fetchUsers,
                  child: const Text('Coba lagi'),
                ),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: userController.fetchUsers,
          child: ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: userController.users.length,
            itemBuilder: (context, index) {
              final user = userController.users[index];
              return Card(
                color: Colors.grey[900],
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  leading: CircleAvatar(child: Text(user.name[0])),
                  title: Text(
                    user.name,
                    style: const TextStyle(color: Colors.white),
                  ),
                  subtitle: Text(
                    '${user.email}\n${user.company.name} • ${user.address.city}',
                    style: const TextStyle(color: Colors.white70),
                  ),
                  isThreeLine: true,
                  trailing: const Icon(Icons.chevron_right, color: Colors.white54),
                  onTap: () => Get.to(() => UserDetailPage(user: user)),
                ),
              );
            },
          ),
        );
      }),
    );
  }
}