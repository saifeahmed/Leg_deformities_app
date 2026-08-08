import 'package:flutter/material.dart';

class CuostmBouttn extends StatelessWidget {
  CuostmBouttn({super.key, this.ontab, required this.text, this.color});
  String text;
  Color? color;
  final void Function()? ontab;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontab,
      child: Container(
        decoration: BoxDecoration(
            color: color ?? Color.fromARGB(255, 40, 139, 196),
            borderRadius: BorderRadius.circular(30)),
        width: double.maxFinite,
        height: 60,
        child: Center(
          child: Text(
            text,
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
    );
  }
}
