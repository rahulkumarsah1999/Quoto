import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:task_manager/screens/home_screen.dart';

class LoginController extends GetxController{
  final FirebaseAuth _auth = FirebaseAuth.instance;
  var isLoading = false.obs;
  var error = ''.obs;


  Future<void> loginUser (String email, String password) async{
    try{
      isLoading.value = true;

      await _auth.signInWithEmailAndPassword(
          email: email.trim(),
          password: password.trim(),
      );
      Get.snackbar("Success", "Login Successful");
      Get.offAll(() => HomeScreen());
    }on FirebaseAuthException catch(e) {
      String message = "Login Failed";

      if (e.code == 'user-not-found') {
        message = 'No user found for this email.';
      } else if (e.code == 'wrong-password') {
        message = 'Wrong password provided.';
      } else if (e.code == 'invalid-email') {
        message = 'Invalid email address.';
      }
      Get.snackbar("Error", message);
    }catch (e) {
      Get.snackbar("Error", e.toString());
    }finally{
      isLoading.value = false;
      }
    }
  }
