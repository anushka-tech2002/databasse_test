import 'package:flutter/material.dart';

Widget commontextfield({
  required String hinttext,
  required TextEditingController controller,
}) {
  return TextFormField(
    controller: controller,
    decoration: InputDecoration(
      //contentPadding: EdgeInsets.all(),
      hintText: hinttext,
      //hintStyle: TextStyle(fontSize: hintfontsize ?? 14.0, color: Colors.grey.shade400),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.red, width: 1.2),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: const BorderSide(color: Colors.red, width: 1.2),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade400),
      ),

      //suffixIcon: icon ?? imagepath,
    ),
    validator: (value) {
      if (controller.text.isEmpty) {
        return "Required";
      }
      return null;
    },
  );
}
