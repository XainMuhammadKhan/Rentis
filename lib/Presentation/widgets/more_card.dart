import 'package:flutter/material.dart';
import 'package:rentis/data/models/car_models.dart';
import 'package:rentis/utils/Colors.dart';

class MoreCard extends StatelessWidget {
  final CarModels car;
  MoreCard({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.moreContainerColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.containerShadowColor,
            blurRadius: 5,
            spreadRadius: 5,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                car.model,
                style: TextStyle(
                  color: AppColors.primaryTextColor,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 5),
              Text(
                ">${car.distance.toString()}Km",
                style: TextStyle(
                  color: AppColors.primaryTextColor,
                  fontSize: 14,
                ),
              ),
              SizedBox(width: 10),
              Icon(
                Icons.battery_full_rounded,
                color: AppColors.primaryTextColor,
                size: 16,
              ),
              SizedBox(width: 5),
              Text(
                ">${car.fuelCapacity.toString()}L",
                style: TextStyle(
                  color: AppColors.primaryTextColor,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          Icon(
            Icons.arrow_forward_ios_rounded,
            color: AppColors.primaryTextColor,
            size: 24,
          ),
        ],
      ),
    );
  }
}
