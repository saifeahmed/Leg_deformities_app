/// A single classification result returned by the detection API,
/// e.g. `{"class": "BowLeg"}`.
class ClassPrediction {
  final String className;

  const ClassPrediction({required this.className});

  factory ClassPrediction.fromJson(Map<String, dynamic> json) {
    return ClassPrediction(className: json['class'] as String? ?? 'Unknown');
  }

  Map<String, dynamic> toJson() => {'class': className};
}
