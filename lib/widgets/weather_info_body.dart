import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app1/cubits/get%20weather%20cubit/get_weather_cubit.dart';
import 'package:weather_app1/main.dart';
import 'package:weather_app1/models/weather_model.dart';

class Weatherinfobody extends StatelessWidget {
  const Weatherinfobody({super.key, required this.weather, });
  final WeatherModel weather;
  @override
  Widget build(BuildContext context) {
   WeatherModel weatherModel= BlocProvider.of<GetWeatherCubit>(context).weatherModel!;
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(begin: AlignmentGeometry.topCenter,
          end: AlignmentGeometry.bottomCenter,
          colors: [
           getThemeColor(weatherModel.weatherCondition),
           getThemeColor(weatherModel.weatherCondition)[300]!,
           getThemeColor(weatherModel.weatherCondition)[50]!,
          ]
          )
        ),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(weatherModel.cityName,
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold
              ),
              ),
              Text('ubdated at ${weatherModel.date.hour}:${weatherModel.date.minute}',
              style: TextStyle(
                fontSize: 24,
              ),
              ),
              SizedBox(
                height: 32,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                 Image.network(
                  'https:${weatherModel.image}'
                 ),
                 Text(weatherModel.temp.round().toString(),
                 style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 32
                 ),
                 ),
                 Column(
                  children: [
                    Text('maxtemp: ${weatherModel.maxTemp.round()}',
                    style: TextStyle(
                      fontSize: 16
                    ),
                    ),
                    Text('mintemp: ${weatherModel.mintemp.round()}',
                    style: TextStyle(
                      fontSize: 16
                    ),
                    ),
                  ],
                 )
                ],
              ),
              SizedBox(
                height: 32,
              ),
              Text(weatherModel.weatherCondition,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 32
              ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

