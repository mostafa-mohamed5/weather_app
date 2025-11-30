import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app1/cubits/get%20weather%20cubit/get_weather_states.dart';
import 'package:weather_app1/models/weather_model.dart';
import 'package:weather_app1/services/weather_service.dart';
import 'package:weather_app1/view/search_view.dart';

class GetWeatherCubit extends Cubit < WeatherState>
{
  GetWeatherCubit() : super (WeatherInitialState());

 WeatherModel? weatherModel;

  getWeather({required String cityName} ) async
 {
  try {
  weatherModel =
                      await WeatherService(dio: Dio()).getCurrentWeather(cityName: cityName);
                 emit(WeatherLoadedState(weatherModel!)); 
} on Exception catch (e) {
  emit(WeatherFasilureState(e.toString()));
}

              
 }

}