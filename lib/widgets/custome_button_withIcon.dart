import 'package:flutter/material.dart';

class CustomeButtonWithicon extends StatelessWidget {
  const CustomeButtonWithicon({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconcolor,
    this.ontab,
  });
  final String title, subtitle;
  final Color iconcolor;
  final IconData icon;
  final void Function()? ontab;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: GestureDetector(
        onTap: ontab,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 15),
          height: 80,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: Colors.black12.withOpacity(0.15),
                blurRadius: 6,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: iconcolor.withOpacity(0.1), // Change color as needed
                ),
                padding: EdgeInsets.all(8),
                child: Icon(
                  icon,
                  size: 35,
                  color: iconcolor,
                ),
              ),
              SizedBox(
                width: 10,
                height: 10,
              ),
              Padding(
                padding: EdgeInsets.only(top: 18, right: 5),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Spacer(
                flex: 1,
              ),
              Icon(
                Icons.arrow_forward_ios_outlined,
                size: 20,
                color: Colors.grey,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
