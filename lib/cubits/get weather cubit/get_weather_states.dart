import 'package:weather_app1/models/weather_model.dart';

class WeatherState {}


class WeatherInitialState extends WeatherState{}

class WeatherLoadedState  extends WeatherState
{
  final WeatherModel weatherModel;

  WeatherLoadedState(this.weatherModel);
}

class WeatherFasilureState  extends WeatherState
{
  final String errMessage;

  WeatherFasilureState(this.errMessage);
}

