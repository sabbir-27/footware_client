import 'package:flutter/material.dart';
import 'package:footware_client/controller/login_controller.dart';
import 'package:footware_client/widgets/otp_txt_field.dart';
import 'package:get/get.dart';

import 'login_page.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LoginController>(builder: (ctrl) {
      return Scaffold(
        body: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.blueGrey[50],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Create Your Account!!",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),
              const SizedBox(height: 20),

              // Name Field
              TextField(
                controller: ctrl.registerNameCtrl,
                keyboardType: TextInputType.name,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  prefixIcon: const Icon(Icons.person),
                  labelText: "Your Name",
                  hintText: "Enter your Name",
                ),
              ),

              const SizedBox(height: 20),

              // Mobile Number Field
              TextField(
                controller: ctrl.registerNumberCtrl,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  prefixIcon: const Icon(Icons.phone_android),
                  labelText: "Mobile Number",
                  hintText: "Enter your mobile number",
                ),
              ),
              const SizedBox(height: 20),

              // OTP Field
              OtpTxtField(
                otpController: ctrl.otpController,
                visble: ctrl.otpFieldShown,
                otpComplete: (otp) {
                  ctrl.otpEnter = int.tryParse(otp ?? '0000');
                },
              ),

              const SizedBox(height: 20),

              // Register / Send OTP Button
              ElevatedButton(
                onPressed: () {
                  if (ctrl.otpFieldShown) {
                    ctrl.addUser();
                  } else {
                    ctrl.sendOtp();
                  }
                },
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.deepPurple,
                ),
                child: Text(ctrl.otpFieldShown ? 'Register' : 'Send OTP'),
              ),

              const SizedBox(height: 20),

              TextButton(
                onPressed: () {
                  Get.to( const LoginPage());
                },
                child: const Text('Login'),
              ),
            ],
          ),
        ),
      );
    });
  }
}
