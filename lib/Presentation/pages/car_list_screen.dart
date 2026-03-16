import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rentis/Presentation/bloc/bloc/car_bloc.dart';
import 'package:rentis/Presentation/widgets/car_card.dart';
import 'package:rentis/data/models/car_models.dart';
import 'package:rentis/utils/Colors.dart';

class CarListScreen extends StatelessWidget {
  CarListScreen({super.key});
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBgColor,
      appBar: AppBar(
        backgroundColor: AppColors.primaryBgColor,
        foregroundColor: AppColors.secondaryTextColor,
        title: Center(
          child: Text(
            "Available Cars",
            style: TextStyle(
              color: AppColors.secondaryTextColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
      body: BlocBuilder<CarBloc, CarState>(builder: (context, state) {
        if (state is CarsLoading) {
          return Center(child: CircularProgressIndicator());
        } else if (state is CarsLoaded) {
          List<CarModels> cars = state.cars;
          return ListView.builder(
            itemCount: cars.length,
            itemBuilder: (context, index) {
              return CarCard(car: cars[index]);
            },
          );
        } else if (state is CarsError) {
          return Center(child: Text(state.message));
        } else {
          return Container();
        }
      }),
    );
  }
}
