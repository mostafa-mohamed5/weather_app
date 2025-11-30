
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app1/cubits/get%20weather%20cubit/get_weather_cubit.dart';
import 'package:weather_app1/models/weather_model.dart';
import 'package:weather_app1/services/weather_service.dart';

class Searchview extends StatelessWidget {
  const Searchview({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Search City'),
        backgroundColor: Colors.orange[300],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Center(
          child: TextField(
            onSubmitted:  (value)async 
            {            
         var getWeatherCubit =   BlocProvider.of<GetWeatherCubit>(context);
         getWeatherCubit.getWeather(cityName: value);
              Navigator.pop(context);
         
            },
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(
                vertical: 30,
                horizontal: 15
              ),
              labelText: 'Search',
              suffixIcon: Icon(Icons.search),
              hintText: 'Enter City Name',
              border: OutlineInputBorder(
                 borderRadius: BorderRadius.circular(10),
                 borderSide: BorderSide(
                  color: Colors.amber
                 )
              ),
             
            ),
            
          ),
        ),
      ),
    );
  }
}


