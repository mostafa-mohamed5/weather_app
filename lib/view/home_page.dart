import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app1/cubits/get%20weather%20cubit/get_weather_cubit.dart';
import 'package:weather_app1/cubits/get%20weather%20cubit/get_weather_states.dart';
import 'package:weather_app1/main.dart';
import 'package:weather_app1/models/weather_model.dart';
import 'package:weather_app1/view/search_view.dart';
import 'package:weather_app1/widgets/no_weather_body.dart';

import 'package:weather_app1/widgets/weather_info_body.dart';

class Homeview extends StatelessWidget {
  const Homeview({super.key});

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
        appBar: AppBar(
          title: Text('Weather App',
          style: TextStyle(
            color: Colors.white
          ),
          ),
          backgroundColor:getThemeColor(
            BlocProvider.of<GetWeatherCubit>(context).weatherModel?.weatherCondition
          ),
          actions: [
            IconButton(onPressed: (){
              Navigator.push(
                context, MaterialPageRoute(
                  builder: (context)=>Searchview(),
                  ),
                  );
            }, icon: Icon(
               Icons.search,
            color: Colors.white,
            size: 30,
            ))
          ],
        ),
        body: BlocBuilder<GetWeatherCubit,WeatherState>(builder: (context,State){
          if (State is WeatherInitialState)
          {
            return  Noweatherbody();
          }else if(State is WeatherLoadedState)
          {
            
            return Weatherinfobody(
             weather: State.weatherModel,
            );
          }else
          {
            return const Text('oops there was an error');
          }
        })
           
      );
  }
}


