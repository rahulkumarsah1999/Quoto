import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class TaskDialog extends StatelessWidget {
  final String hintText;
  final String buttonText;
  final String initialValue;
  final Function(String value) onConfirm;
   const TaskDialog({super.key,
     required this.hintText,
     required this.buttonText,
     required this.initialValue,
     required this.onConfirm,
   });
  @override
  Widget build(BuildContext context) {
    final TextEditingController textController = TextEditingController(text: initialValue);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TextField(
          controller: textController,
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            hintText: hintText,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
              onPressed: (){
                final text = textController.text.trim();
                if (text.isNotEmpty) {
                  onConfirm(text);
                  textController.clear();
                  Get.back();
                }
              },
              child: Text(buttonText),
          ),
        )
      ],
    );
  }
}
