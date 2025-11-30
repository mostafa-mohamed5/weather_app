import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app1/cubits/get%20weather%20cubit/get_weather_cubit.dart';
import 'package:weather_app1/cubits/get%20weather%20cubit/get_weather_states.dart';
import 'package:weather_app1/view/home_page.dart';

void main() {
  runApp(WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetWeatherCubit(),
      child: Builder(
        builder: (context) => BlocBuilder<GetWeatherCubit, WeatherState>(
          builder: (context, state) {
            return MaterialApp(
              theme: ThemeData(
                primarySwatch: getThemeColor(
                  BlocProvider.of<GetWeatherCubit>(
                    context,
                  ).weatherModel?.weatherCondition,
                ),
              ),
              home: Homeview(),
            );
          },
        ),
      ),
    );
  }
}
MaterialColor getThemeColor(String? condition) {
  if (condition == null) {return Colors.teal;}

  String c = condition.toLowerCase();

  // خطوة تصنيف الحالة "Category"
  String type = "";

  if (c.contains("sunny") || c.contains("clear")) {
    type = "sun";
  } else if (c.contains("cloud")) {
    type = "cloud";
  } else if (c.contains("mist") ||
      c.contains("fog") ||
      c.contains("freezing fog")) {
    type = "fog";
  } else if (c.contains("rain") ||
      c.contains("drizzle") ||
      c.contains("shower")) {
    type = "rain";
  } else if (c.contains("snow") ||
      c.contains("blizzard") ||
      c.contains("sleet") ||
      c.contains("ice pellets")) {
    type = "snow";
  } else if (c.contains("thunder")) {
    type = "thunder";
  } else {
    type = "default";
  }

  // الخطوة الثانية: switch على التصنيف
  switch (type) {
    case "sun":
      return Colors.orange;

    case "cloud":
      return Colors.blueGrey;

    case "fog":
      return Colors.grey;

    case "rain":
      return Colors.blue;

    case "snow":
      return Colors.lightBlue;

    case "thunder":
      return Colors.deepPurple;

    default:
      return Colors.teal;
  }
}
