import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:footware_client/pages/home_page.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:otp_text_field_v2/otp_field_v2.dart';
import '../model/user/user.dart';

class LoginController extends GetxController {
  GetStorage box =GetStorage();

  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  late CollectionReference userCollection;

  TextEditingController registerNameCtrl = TextEditingController();
  TextEditingController registerNumberCtrl = TextEditingController();
  TextEditingController loginNumberCtrl = TextEditingController();
  OtpFieldControllerV2 otpController = OtpFieldControllerV2();

  bool otpFieldShown = false;
  int? otpSend;
  int? otpEnter;
 User ?loginUser;

  void onReady(){
    Map<String,dynamic>? user=box.read('loginUser');
    if(user!=null){
      loginUser=User.fromJson(user);
      Get.to(HomePage());
    }
    super.onReady();
  }

  @override
  void onInit() {
    userCollection = firestore.collection('users');
    super.onInit();
  }

  Future<void> addUser() async {
    int? number = int.tryParse(registerNumberCtrl.text);
    if (number == null) {
      Get.snackbar('Error', 'Invalid number format', colorText: Colors.red);
      return;
    }

    try {
      if (otpSend == otpEnter) {
        DocumentReference doc = userCollection.doc();
        User user = User(
          id: doc.id,
          name: registerNameCtrl.text.trim(),
          number: number,
        );

        await doc.set(user.toJson());

        Get.snackbar('Success', 'User added successfully', colorText: Colors.green);
        registerNameCtrl.clear();
        registerNumberCtrl.clear();
        otpController.clear();
      } else {
        Get.snackbar('Error', 'Incorrect OTP', colorText: Colors.red);
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to add user', colorText: Colors.red);
      print('AddUser Error: $e');
    }
  }

  Future<void> sendOtp() async {
    try {
      int? number = int.tryParse(registerNumberCtrl.text);
      if (number == null) {
        Get.snackbar('Error', 'Invalid number format', colorText: Colors.red);
        return;
      }

      final random = Random();
      int otp = 1000 + random.nextInt(9000);
      String mobileNumber = registerNumberCtrl.text;

      // 🔴 Real API call comment out, for testing use only random OTP
      // String url = '';
      // Response response = await GetConnect().get(url);

      print("Generated OTP: $otp");

      // ❗ For now, assume it always works
      otpFieldShown = true;
      otpSend = otp;
      Get.snackbar('Success', 'OTP sent successfully', colorText: Colors.green);

    } catch (e) {
      print('OTP Error: $e');
      Get.snackbar('Error', 'Failed to send OTP', colorText: Colors.red);
    } finally {
      update();
    }
  }

  /// ✅ Login with Phone Number
  Future<void> loginWithPhone() async {
    String phoneNumber = loginNumberCtrl.text;

    if (phoneNumber.isNotEmpty) {
      try {
        var querySnapshot = await userCollection
            .where('number', isEqualTo: int.tryParse(phoneNumber))
            .limit(1)
            .get();

        if (querySnapshot.docs.isNotEmpty) {
          var userDoc = querySnapshot.docs.first;
          var userData = userDoc.data() as Map<String, dynamic>;
          box.write('loginUser', userData);
           loginNumberCtrl.clear();
          Get.to(HomePage());
          Get.snackbar('Success', 'Login Successful', colorText: Colors.green);

          // You can store userData or navigate to next screen
        } else {
          Get.snackbar('Error', 'User not found, please register', colorText: Colors.red);
        }
      } catch (error) {
        print("Failed to login: $error");
        Get.snackbar('Error', 'Failed to Login', colorText: Colors.red);
      }
    } else {
      Get.snackbar('Error', 'Please enter a phone number', colorText: Colors.red);
    }
  }

  @override
  void onClose() {
    registerNameCtrl.dispose();
    registerNumberCtrl.dispose();
    loginNumberCtrl.dispose();
    super.onClose();
  }
}
