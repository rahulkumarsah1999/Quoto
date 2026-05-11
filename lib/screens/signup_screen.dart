import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager/controllers/signup_controller.dart';
import 'package:task_manager/screens/login_screen.dart';
import 'package:task_manager/widgets/Input_field.dart';
import 'package:task_manager/widgets/round_button.dart';

class SignupScreen extends StatelessWidget {
   SignupScreen({super.key});
final SignupController controller = Get.put(SignupController());
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmpasswordController = TextEditingController();


  @override
  Widget build(BuildContext context) {
    double screenwidth = MediaQuery.of(context).size.width;
    double screenheight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Align(
                alignment: Alignment.topLeft,
                child: Image.asset('assets/images/Logo1.png',height: 80,)),
             SizedBox(height: screenheight*0.08),
             Text(
                "Sign In",
                style: TextStyle(
                  color: Theme.of(context).primaryColor,
                  fontSize: 30,
                  fontWeight: FontWeight.w900,
                ),
              ),

            SizedBox(height: screenheight*0.05,),
            Padding(
              padding:  EdgeInsets.symmetric(horizontal: screenwidth*0.04),
              child: Text(
                "Please enter your email and password to continue.",
                style: TextStyle(
                  color: Colors.blueGrey.shade700,
                  fontSize: 25,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            SizedBox(height: screenheight*0.02),
            Padding(
              padding:  EdgeInsets.symmetric(horizontal: screenwidth*0.04),
              child: Obx(() => CustomInput(
                label: "Email",
                hint: "Email Address...",
                icon: Icons.email,
                controller: emailController,
                errorText: controller.emailError.value.isEmpty
                    ? null
                    : controller.emailError.value,
              )),
            ),
            SizedBox(height: screenheight*0.005),
             Padding(
               padding:  EdgeInsets.symmetric(horizontal: screenwidth*0.04),
               child: Obx(() => CustomInput(
                  label: "Password",
                  hint: "Enter Password...",
                  icon: Icons.password_outlined,
                  obscureText: true,
                  controller: passwordController,
                  errorText: controller.passwordError.value.isEmpty
                      ? null
                      : controller.passwordError.value,
                )),
             ),
            SizedBox(height: screenheight*0.005),
            SizedBox(height: screenheight*0.005),
                Padding(
                  padding:  EdgeInsets.symmetric(horizontal: screenwidth*0.04),
                  child: Obx(() => CustomInput(
                      hint: "Confirm Password...",
                      label: "Confirm Password",
                      icon: Icons.password_outlined,
                      obscureText: true,
                      controller: confirmpasswordController,
                      errorText: controller.confirmPasswordError.value.isEmpty
                          ? null
                          : controller.confirmPasswordError.value,
                    )),
                ),

            SizedBox(height: screenheight*0.005),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
              ],
            ),
            SizedBox(height: screenheight*0.02),
            SizedBox(
              width: screenwidth*0.9,
              child: Obx(() => controller.isLoading.value
                  ? const Center(child: CircularProgressIndicator())
                  : RoundButton(
                btnName: 'Sign In',
                onTap: (){
                  controller.signupUser(
                      emailController.text,
                      passwordController.text,
                      confirmpasswordController.text,

                  );
                },
              ),
              ),),
            SizedBox(height: screenheight*0.12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Already have an account?",
                  style: TextStyle(
                    color: Colors.blueGrey.shade700,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                InkWell(
                  onTap:  (){
                    Get.off( LoginScreen());
                  },
                  child: Text(
                    "Log In",
                    style: TextStyle(
                      color: Colors.blue,
                    ),
                  ),
                ),
                ]
            ),
              ],
            ),
          ),
        ),
    );
  }
}
