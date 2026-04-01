class FiveDayData {
  final String? dateTime;
  final int? temp;

  FiveDayData({this.dateTime, this.temp});

  factory FiveDayData.fromJson(Map<String, dynamic> json) {
    return FiveDayData(
      dateTime: json["dt_txt"]?.toString(),
      temp: (json["main"]["temp"] as num).toInt(),
    );
  }
  Map<String, dynamic> toJson() {
    return {
      "dateTime": this.dateTime,
      "temp": this.temp,
    };
  }
//
}