import 'package:flutter/material.dart';

/// Detection-type selector card shown on the Home screen
/// (e.g. "Leg Deformities", "ACL Analysis").
///
/// NOTE: kept the original `buildCard1` name to minimize churn for
/// anything referencing it, even though it should really be
/// PascalCase like a normal widget class — rename freely if you'd
/// like, it's just a class name.
class buildCard1 extends StatelessWidget {
  const buildCard1({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.ontap,
    required this.color1,
    required this.color2,
  });

  final String title, subtitle;
  final String icon;
  final Color color1;
  final Color color2;
  final void Function()? ontap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontap,
      child: Container(
        width: 160,
        height: 200,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black12.withOpacity(0.15),
              blurRadius: 6,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 15),
              child: CircleAvatar(
                backgroundColor: color1.withOpacity(0.4),
                radius: 30,
                child: Image.asset(icon, height: 40, width: 50),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 20, bottom: 10),
              child: Center(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}
