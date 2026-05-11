import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager/controllers/login_controller.dart';
import 'package:task_manager/widgets/Input_field.dart';
import 'package:task_manager/widgets/round_button.dart';

import 'forgot_pass.dart';
import 'signup_screen.dart';

class LoginScreen extends StatelessWidget {
   LoginScreen({super.key});
  final LoginController controller =Get.put(LoginController());
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();


  @override
  Widget build(BuildContext context)  {
    double screenwidth = MediaQuery.of(context).size.width;
    double screenheight = MediaQuery.of(context).size.height;
    return Scaffold(

      body: SafeArea(
        child: Padding(
          padding:  EdgeInsets.symmetric(
          horizontal: screenwidth*0.04,
          ),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topLeft,
                    child: Image.asset('assets/images/Logo1.png',height: 80,)),
                 SizedBox(height: screenheight*0.07),
                 Text(
                    "Log In",
                    style: TextStyle(
                      color: Theme.of(context).primaryColor,
                      fontSize: 35,
                      fontWeight: FontWeight.w900,
                    ),
                  ),

                SizedBox(height: screenheight*0.02,),
                Text(
                  "Please enter your email and password to continue.",
                  style: TextStyle(
                    color: Colors.blueGrey.shade700,
                    fontSize: 25,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: screenheight*0.012),
                CustomInput(
                  label: 'Email',
                    hint: "Email Address...",
                    icon: Icons.email,
                  controller: emailController,
                ),
                SizedBox(height: screenheight*0.025),
                CustomInput(
                    hint: "Enter Password...",
                    icon: Icons.password_outlined,
                    obscureText: true,
                  controller: passwordController, label: 'PassWord',
                ),
                SizedBox(height: screenheight*0.005),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [

                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton(
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (context) =>  CustomDialog(),
                          );
                        },
                        child: const Text("Forgot Password?",
                            style: TextStyle(color: Colors.blue)),

                      ),
                    ),
                  ],
                ),
                SizedBox(height: screenheight*0.02),
                SizedBox(
                  width: screenwidth*0.9,
                    child: Obx(() => controller.isLoading.value
                        ? const Center(child: CircularProgressIndicator())
                        : RoundButton(
                      btnName: 'Log in',
                      onTap: (){
                        controller.loginUser(
                            emailController.text,
                            passwordController.text
                        );
                      },
                  ),
                ),),
                SizedBox(height: screenheight*0.03),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have an account?",
                      style: TextStyle(
                        color: Colors.blueGrey.shade700,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    InkWell(
                      onTap:  (){
                        Get.off(() => SignupScreen());
                      },
                    child: Text(
                      "Sign Up",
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
      ),
    );
  }
}
