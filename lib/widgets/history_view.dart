import 'package:flutter/material.dart';

class histoy_view extends StatelessWidget {
  final String category, prediction, time;
  final Color color;
  final IconData icon;

  const histoy_view({
    Key? key,
    required this.category,
    required this.prediction,
    required this.time,
    required this.color,
    required this.icon,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black12.withOpacity(0.1),
            blurRadius: 6,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            category,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),
          Text(
            'Result: $prediction',
            style: TextStyle(fontSize: 16, color: Colors.black87),
          ),
          Spacer(),
          Row(
            children: [
              Icon(icon, color: color),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(category),
                  Text(prediction, style: TextStyle(color: color)),
                ],
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(time),
            ],
          ),
        ],
      ),
    );
  }
}
