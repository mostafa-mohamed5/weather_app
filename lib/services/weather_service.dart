import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:weather_app1/models/weather_model.dart';

class WeatherService
{
 final Dio dio;
final String baseUrl = 'http://api.weatherapi.com/v1';
final String apiKey = 'e259ae72602b4f85a14131929252111';

  WeatherService({required this.dio});
 Future< WeatherModel> getCurrentWeather({required String cityName})
async {
try {
  Response response  =await dio.get(
    '$baseUrl/forecast.json?key=$apiKey&q=$cityName&days=14#');
    
    WeatherModel weatherModel =WeatherModel.fromjson(response.data);
  
    return weatherModel;
} on DioException catch (e) {

  final String errMessage = e.response?.data['error']['message'] ?? 'oops there was an error try later';
  throw Exception(errMessage);
   } catch (e)
   {
    log(e.toString());
    throw Exception('oops there was an error try later');
   }
 }
}