class WeatherModel {
  String cityName;
  String image;
  DateTime date;
  double temp;
  double maxTemp;
  double minTemp;
  String weatherCondation;

  WeatherModel({
    required this.cityName,
    required this.date,
    required this.image,
    required this.maxTemp,
    required this.minTemp,
    required this.temp,
    required this.weatherCondation,
  });

  factory WeatherModel.fromJson(json) {
    return WeatherModel(
      cityName: json['location']['name'],
      date: DateTime.parse(json['current']['last_updated']),
      image: json['current']['condition']['icon'],
      maxTemp: json['forecast']['forecastday'][0]['day']['maxtemp_c'],
      minTemp: json['forecast']['forecastday'][0]['day']['mintemp_c'],
      temp: json['forecast']['forecastday'][0]['day']['avgtemp_c'],
      weatherCondation: json['current']['condition']['text'],
    );
  }
}
