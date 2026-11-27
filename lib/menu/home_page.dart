import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:belajar_flutter1/components/custom_makanan_card.dart';
import 'package:belajar_flutter1/controllers/list_makanan_controller.dart';
import 'package:belajar_flutter1/routes.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final controller = Get.put(ListMakananController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Daftar Makanan'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: Obx(
        () => ListView.builder(
          padding: const EdgeInsets.all(10),
          itemCount: controller.makananList.length,
          itemBuilder: (context, index) {
            final makanan = controller.makananList[index];

            return CustomMakananCard(
              makanan: makanan,
              onTap: () {
                Get.toNamed(Routes.detailMakanan, arguments: makanan);
              },
            );
          },
        ),
      ),
    );
  }
}