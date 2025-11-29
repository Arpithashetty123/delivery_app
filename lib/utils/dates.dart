



class Dates {
  static List<String> get  weekdays => ["Mon","Tue","Wed","Thu","Fri","Sat","Sun"];
  static DateTime get now => DateTime.now();
  static DateTime get today => DateTime(now.year,now.month,now.day);
}