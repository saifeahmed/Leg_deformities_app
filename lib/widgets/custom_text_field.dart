import 'package:flutter/material.dart';

class CustomTextfield extends StatelessWidget {
  CustomTextfield({super.key, this.onchange, this.hint});
  Function(String)? onchange;
  String? hint;
  TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: (data) {
        if (data!.isEmpty) {
          return "field is requierd";
        }

        const pattern = r'^[a-zA-Z0-9._%+-]+@[gamil|yahoo]+\.(com)$';
        final regex = RegExp(pattern);

        return data.isNotEmpty && !regex.hasMatch(data)
            ? 'Enter a valid email address'
            : null;
      },
      onChanged: onchange,
      decoration: InputDecoration(
        hoverColor: Colors.blue[500],
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.black),
        border: const OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(30)),
            borderSide: BorderSide(
              color: Colors.black,
            )),
        enabledBorder: const OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(30)),
            borderSide: BorderSide(
              color: Colors.black,
            )),
      ),
    );
  }
}
