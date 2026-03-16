import 'package:flutter/material.dart';
import 'package:flutter_map/plugin_api.dart';
import 'package:latlong2/latlong.dart';
import 'package:rentis/Presentation/widgets/elevated_button.dart';
import 'package:rentis/data/models/car_models.dart';
import 'package:rentis/utils/Colors.dart';
import 'package:rentis/utils/Images.dart';

class Mapdetailspage extends StatelessWidget {
  final CarModels car;
  Mapdetailspage({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: Icon(Icons.arrow_back),
        ),
      ),
      body: Stack(
        children: [
          // allow the map to render under the app bar/status bar
          Positioned.fill(
            child: SafeArea(
              top: false,
              child: FlutterMap(
                options: MapOptions(center: LatLng(51, -0.9), zoom: 13),
                children: [
                  TileLayer(
                    urlTemplate:
                        "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
                    userAgentPackageName: 'com.example.rentis',
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: carDetailsCard(car: car),
          ),
        ],
      ),
    );
  }
}

Widget carDetailsCard({required CarModels car}) {
  return SizedBox(
    height: 350,
    child: Stack(
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.containerTransColor,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.containerShadowColor,
                blurRadius: 10,
                spreadRadius: 0,
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20),
              Text(
                "${car.model}",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryTextColor,
                ),
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  Icon(Icons.directions_car, color: AppColors.primaryTextColor),

                  Text(
                    "${car.distance} Km",
                    style: TextStyle(
                      color: AppColors.primaryTextColor,
                      fontSize: 14,
                    ),
                  ),
                  SizedBox(width: 5),
                  Icon(
                    Icons.battery_full_rounded,
                    color: AppColors.primaryTextColor,
                  ),

                  Text(
                    "${car.fuelCapacity} L",
                    style: TextStyle(
                      color: AppColors.primaryTextColor,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Container(
            height: 240,
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.primaryBgColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(30),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Features",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                featureIcons(),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "\$${car.pricePerDay}/week",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    elevatedButton(
                      radius: 20,
                      fontsize: 18,
                      height: 40,
                      width: 120,
                      fontWeight: FontWeight.bold,
                      backgroundColor: AppColors.secondaryButtonColor,
                      textColor: AppColors.primaryTextColor,
                      childText: "Book Now",
                      onPressed: () {
                        // context.pushnamed
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),

        Positioned(
          top: 40,
          right: 0,
          child: Image.asset(
            AppImages.car1,
            width: 220,
            height: 100,
            fit: BoxFit.cover,
          ),
        ),
      ],
    ),
  );
}

Widget featureIcons() {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      featureIcon(Icons.local_gas_station_outlined, "Diesel", "Common Rail"),
      featureIcon(Icons.speed_rounded, "Acceleration", "0 - 100km/s"),
      featureIcon(Icons.ac_unit_rounded, "Cold", "Temp Control"),
    ],
  );
}

Widget featureIcon(IconData icon, String title, String subtitle) {
  return Container(
    padding: const EdgeInsets.all(6),
    constraints: const BoxConstraints(minWidth: 72, minHeight: 72),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: AppColors.containerBorderColor, width: 1),
    ),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 28, color: AppColors.secondaryTextColor),
        const SizedBox(height: 6),
        Flexible(
          child: Text(
            title,
            style: TextStyle(fontSize: 13, color: AppColors.secondaryTextColor),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        const SizedBox(height: 2),
        Flexible(
          child: Text(
            subtitle,
            style: TextStyle(fontSize: 12, color: AppColors.secondaryTextColor),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    ),
  );
}
