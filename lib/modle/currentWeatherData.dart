import 'dart:convert';

import 'package:weatherapp/modle/clouds.dart';
import 'package:weatherapp/modle/coord.dart';
import 'package:weatherapp/modle/main_weather.dart';
import 'package:weatherapp/modle/sys.dart' show Sys;
import 'package:weatherapp/modle/weather.dart' show Weather;
import 'package:weatherapp/modle/wind.dart' show Wind;

class CurrentWeatherData {
  Coord? coord;
  List<Weather>? weather;
  String? base;
  MainWeather? main;
  int? visibility;
  Wind? wind;
  Clouds? clouds;
  int? dt;
  Sys? sys;
  int? timezone;
  int? id;
  String? name;
  int? cod;

  CurrentWeatherData(
      {this.coord,
      this.weather,
      this.base,
      this.main,
      this.visibility,
      this.wind,
      this.clouds,
      this.dt,
      this.sys,
      this.timezone,
      this.id,
      this.name,
      this.cod});

  factory CurrentWeatherData.fromJson(Map<String, dynamic> json) {
    return CurrentWeatherData(
      coord: Coord.fromJson(json["coord"]),
      weather: (json['weather'] as List)
          .map((item) => Weather.fromJson(item))
          .toList(),
      base: json["base"],
      main: MainWeather.fromJson(json["main"]),
      visibility: json["visibility"],
      wind: Wind.fromJson(json["wind"]),
      clouds: Clouds.fromJson(json["clouds"]),
      dt: json["dt"],
      sys: Sys.fromJson(json["sys"]),
      timezone: json["timezone"],
      id: json["id"],
      name: json["name"],
      cod: json["cod"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "coord": this.coord,
      "weather": jsonEncode(this.weather),
      "base": this.base,
      "main": this.main,
      "visibility": this.visibility,
      "wind": this.wind,
      "clouds": this.clouds,
      "dt": this.dt,
      "sys": this.sys,
      "timezone": this.timezone,
      "id": this.id,
      "name": this.name,
      "cod": this.cod,
    };
  }
}
