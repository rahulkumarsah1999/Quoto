import 'package:flutter/material.dart';

class RoundButton extends StatelessWidget {
  final String btnName;
  final Icon? icon;
  final Color? bgColor;
  final TextStyle? textStyle;
  final VoidCallback? onTap;
  const RoundButton({
     super.key,
    required this.btnName,
     this.icon,
     this.bgColor,
    this.textStyle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    double screenwidth = MediaQuery.of(context).size.width;
    return ElevatedButton(
        onPressed:
          onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: bgColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
        child: icon!=null ? Row(
          children: [
            icon!,
            SizedBox(width: screenwidth*0.25,),
            Text(btnName,style: textStyle,),
          ],
        ): Text(btnName,style: textStyle,),
    );
  }
}
