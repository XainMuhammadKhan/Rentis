import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:rentis/utils/Colors.dart';
import 'package:rentis/utils/Images.dart';
import 'package:rentis/data/models/car_models.dart';
import 'package:rentis/utils/routes/route_names.dart';

class CarCard extends StatelessWidget {
  final CarModels car;

  const CarCard({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.goNamed(RouteNames.carDetails, extra: car);
      },
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.tertiaryBgColor,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: AppColors.containerShadowColor,
              spreadRadius: 5,
              blurRadius: 5,
            ),
          ],
        ),
        child: Column(
          children: [
            Image.asset(AppImages.car1, height: 120),
            Text(
              car.model,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Row(
                      children: [
                        Image.asset(AppImages.gps, height: 20),
                        Text('${car.distance.toStringAsFixed(0)}Km'),
                      ],
                    ),
                    SizedBox(width: 20),
                    Row(
                      children: [
                        Image.asset(AppImages.pump, height: 20),
                        Text('${car.fuelCapacity.toStringAsFixed(0)}L'),
                      ],
                    ),
                  ],
                ),
                Text(
                  '\$${car.pricePerDay.toStringAsFixed(2)}/day',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                    color: AppColors.secondaryTextColor,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
