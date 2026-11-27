import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:belajar_flutter1/components/custom_textfield.dart';
import 'package:belajar_flutter1/controllers/login_controller.dart';

import '../components/custom_operator_button.dart';

class LoginPageClone extends StatelessWidget {
  LoginPageClone({super.key});

  final controller = Get.put(LoginController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        // 1. Dibungkus dengan SingleChildScrollView agar halaman bisa di-scroll saat keyboard muncul
        child: SingleChildScrollView(
          child: Padding(
            padding:  EdgeInsets.all(24),
            child: Column(
              children: [
                 SizedBox(
                  height: 20,
                ), // Tambahan jarak atas agar lebih proporsional
                Container(
                  width: 300,
                  height: 100,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Transform.scale(
                    scale: 1.10,
                    child: Image.asset(
                      'lib/Assets/apple_music.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                 SizedBox(height: 32),

                // Judul
                 Text(
                  'Continue with Username',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
                 SizedBox(height: 16),
                 Text(
                  'Enter your username to sign in with an existing account or create a new one.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, color: Colors.white),
                ),
                 SizedBox(height: 32),

                // input password dan username
                CustomTextfield(
                  myHint: 'Username',
                  txtController: controller.txtUsername,
                  isDark: true,
                ),
                 SizedBox(height: 12),
                CustomTextfield(
                  myHint: 'Password',
                  txtController: controller.txtPassword,
                  isPassword: true,
                  isDark: true,
                ),

                 SizedBox(height: 20),

                Obx(
                  () => controller.isLoading.value
                      ?  CircularProgressIndicator()
                      : SizedBox(
                          width: double.infinity,
                          child: CustomOperatorButton(
                            myText: 'Continue',
                            onPressed: () {
                              controller.login();
                            },
                          ),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
