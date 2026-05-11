import 'package:flutter/material.dart';

class CustomInput extends StatefulWidget {
  final String hint;
  final String label;
  final IconData icon;
  final bool obscureText;
  final String? errorText;
  final TextEditingController? controller;
  final TextInputType keyboardType;
  const CustomInput({
    super.key,
    required this.hint,
    required this.label,
    required this.icon,
    this.obscureText = false,
    this.errorText,
    this.controller,
    this.keyboardType = TextInputType.text,
  });
  @override
  State<CustomInput> createState() => _CustomInputState();
}

class _CustomInputState extends State<CustomInput> {
  final FocusNode _focusNode = FocusNode();
  bool isFocused = false;
  bool isHidden = true;
  @override
  void initState() {
    super.initState();
    isHidden = widget.obscureText;
    _focusNode.addListener(() {
      setState(() {
        isFocused = _focusNode.hasFocus;
      });
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool hasError = widget.errorText != null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: hasError
                  ? Colors.red
                  : isFocused
                  ? Colors.deepPurple
                  : Colors.grey.shade400,
              width: isFocused ? 1.5 : 1,
            ),
          ),

          child: TextField(
            focusNode: _focusNode,
            controller: widget.controller,
            keyboardType: widget.keyboardType,
            obscureText: widget.obscureText ? isHidden : false,
            decoration: InputDecoration(
              hintText: widget.hint,
              labelText: widget.label,

              prefixIcon: Icon(
                widget.icon,
                color: isFocused ? Colors.deepPurple : Colors.grey,
              ),

              suffixIcon: widget.obscureText
                  ? IconButton(
                      onPressed: () {
                        setState(() {
                          isHidden = !isHidden;
                        });
                      },

                      icon: Icon(
                        isHidden
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                      ),
                    )
                  : null,

              border: InputBorder.none,

              contentPadding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 18,
              ),
            ),
          ),
        ),

        if (hasError)
          Padding(
            padding: const EdgeInsets.only(left: 12, top: 6),

            child: Text(
              widget.errorText!,
              style: const TextStyle(color: Colors.red, fontSize: 12),
            ),
          ),
      ],
    );
  }
}
