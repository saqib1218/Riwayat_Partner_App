class DayAvailability {
  String day;
  bool breakfast;
  bool lunch;
  bool dinner;

  DayAvailability({
    required this.day,
    this.breakfast = false,
    this.lunch = false,
    this.dinner = false,
  });

  factory DayAvailability.fromJson(Map<String, dynamic> json) {
    return DayAvailability(
      day: json['day'],
      breakfast: json['breakfast'] ?? false,
      lunch: json['lunch'] ?? false,
      dinner: json['dinner'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'day': day,
      'breakfast': breakfast,
      'lunch': lunch,
      'dinner': dinner,
    };
  }
}
