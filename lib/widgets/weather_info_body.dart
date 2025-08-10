import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubites/get_weather_cubit/get_weather_cubit.dart';
import 'package:weather_app/functions/get_theme_color.dart';

class WeatherInfoBody extends StatelessWidget {
  const WeatherInfoBody({super.key});

  @override
  Widget build(BuildContext context) {
    var weatheInfo = BlocProvider.of<GetWeatherCubit>(context).weatherModel!;
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            getThemeColor(condition: weatheInfo.weatherCondation),
            getThemeColor(condition: weatheInfo.weatherCondation)[300]!,
            getThemeColor(condition: weatheInfo.weatherCondation)[50]!,
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        children: [
          Spacer(flex: 2),
          Text(
            weatheInfo.cityName,
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
          ),
          Text(
            'Updated at: ${weatheInfo.date.hour}:${weatheInfo.date.minute}',
            style: TextStyle(fontSize: 24),
          ),
          Spacer(flex: 1),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Image.network('https:${weatheInfo.image}'),
              Text(
                weatheInfo.temp.round().toString(),
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
              Column(
                children: [
                  Text(
                    'maxTemp:${weatheInfo.maxTemp.round()}',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'maxTemp:${weatheInfo.minTemp.round()}',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ],
          ),
          Spacer(flex: 1),
          Text(
            weatheInfo.weatherCondation,
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
          ),
          Spacer(flex: 6),
        ],
      ),
    );
  }
}
