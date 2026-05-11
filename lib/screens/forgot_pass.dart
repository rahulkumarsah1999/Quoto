import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager/controllers/forgotpass_controller.dart';
import 'package:task_manager/widgets/round_button.dart';

class CustomDialog extends StatefulWidget {
  const CustomDialog({super.key});

  @override
  State<CustomDialog> createState() => _CustomDialogState();
}

class _CustomDialogState extends State<CustomDialog> {
  final TextEditingController resetEmailcontroller = TextEditingController();

  final ForgotPassController controller = Get.put(ForgotPassController());


  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    return Dialog(
      backgroundColor: Colors.transparent,
      child: SingleChildScrollView(
        child: Container(
          width: screenWidth * 0.85,
          padding: EdgeInsets.all(screenWidth * 0.06),
          decoration: BoxDecoration(
            color: Colors.blue,
            borderRadius: BorderRadius.circular(25),
            boxShadow: const [
              BoxShadow(
                color: Colors.blueAccent,
                blurRadius: 15,
                spreadRadius: 5,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.lock_outline,
                color: Colors.lightBlueAccent,
                size: screenWidth * 0.15,
              ),
              SizedBox(height: screenWidth * 0.04),

              const Text(
                'Reset Password',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: screenWidth * 0.04),

              const Text(
                "Enter your email to reset your password",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70),
              ),

              SizedBox(height: screenWidth * 0.07),
              TextField(
                controller: resetEmailcontroller,
                style: const TextStyle(color: Colors.black),
                decoration: InputDecoration(
                  hintText: "Email Address",
                  hintStyle: const TextStyle(color: Colors.grey),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              SizedBox(height: screenWidth * 0.08),

              Row(
                children: [
                  Expanded(
                    child: RoundButton(
                      btnName: 'Cancel',
                      onTap: () {
                        Get.back();
                      },
                    ),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: Obx(() => controller.isLoading.value
                        ? const Center(child: CircularProgressIndicator())
                        : RoundButton(btnName: 'Send',
                      onTap: () async {
                        await controller.sendResetEmail(
                            resetEmailcontroller.text);

                        if (resetEmailcontroller.text.isNotEmpty) {
                          Get.back();
                        }
                      },
                    )),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    resetEmailcontroller.dispose();
    super.dispose();
  }
}