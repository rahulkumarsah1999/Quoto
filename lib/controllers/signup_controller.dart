import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager/screens/home_screen.dart';

class SignupController extends GetxController{
  final FirebaseAuth _auth = FirebaseAuth.instance;
  var isLoading = false.obs;
  var emailError = ''.obs;
  var passwordError = ''.obs;
  var confirmPasswordError = ''.obs;

  void validateEmail(String email) {
    if (email.isEmpty) {
      emailError.value='Email cannot be empty';
    }  else if (!GetUtils.isEmail(email)){
      emailError.value = 'Invalid email address';
    } else {
      emailError.value = '';
    }
    }

    void validatePassword(String password) {
      if (password.isEmpty) {
        passwordError.value = 'Password cannot be empty';
    }else if (password.length < 6) {
        passwordError.value = 'At least 6 characters long';
    } else if (password.contains(' ')) {
        passwordError.value = 'Password cannot contain spaces';
    } else if (!password.contains(RegExp(r'[A-Z]'))) {
        passwordError.value = 'Needed one uppercase letter';
    } else if (!password.contains(RegExp(r'[a-z]'))) {
        passwordError.value = 'Needed one lowercase';
      }else{
        passwordError.value = '';
      }
  }
  void validateConfirmPassword(String confirmPassword, String password) {
    if(confirmPassword != password){
      confirmPasswordError.value = 'Passwords do not match';
    }else{
      confirmPasswordError.value = '';
    }

  }
  Future<void> signupUser(
      String email,
      String password,
      String confirmPassword,
      ) async{
    validateEmail(email);
    validatePassword(password);
    validateConfirmPassword(confirmPassword, password);
    if(
    emailError.value.isNotEmpty ||
        passwordError.value.isNotEmpty ||
        confirmPasswordError.value.isNotEmpty
    ){
      return;
    }
    try {
      isLoading.value = true;
      await _auth.createUserWithEmailAndPassword(
          email: email.trim(),
          password: password.trim(),
      );
      Get.snackbar("Success", "Signup Successful",
          backgroundColor: Colors.green,
          colorText: Colors.white);

      Get.offAll(() => HomeScreen());

      }on FirebaseAuthException catch(e) {
      String message = "Signup Failed";

      if (e.code == 'email-already-in-use')  {
        message = 'Email already in use';
      }else if (e.code == 'invalid-email')  {
        message = 'Invalid email address';
      }
      Get.snackbar("Error", message,
      backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      }  catch (e) {
      Get.snackbar("Error", e.toString(),
      backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      }  finally{
      isLoading.value = false;
    }
  }
}