import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:rentis/Presentation/widgets/car_card.dart';
import 'package:rentis/Presentation/widgets/more_card.dart';
import 'package:rentis/data/models/car_models.dart';
import 'package:rentis/utils/Colors.dart';
import 'package:rentis/utils/Images.dart';
import 'package:rentis/utils/routes/route_names.dart';

class CarDetailsPage extends StatefulWidget {
  final CarModels car;
  CarDetailsPage({super.key, required this.car});

  @override
  State<CarDetailsPage> createState() => _CarDetailsPageState();
}

class _CarDetailsPageState extends State<CarDetailsPage>
    with SingleTickerProviderStateMixin {
  AnimationController? _controller;
  Animation<double>? _animation;

  @override
  void initState() {
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );

    _animation = Tween<double>(begin: 1.0, end: 1.5).animate(_controller!)
      ..addListener(() {
        setState(() {});
      });

    _controller!.forward();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [Icon(Icons.info_outline_rounded), Text("Car Details")],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            CarCard(
              car: CarModels(
                model: widget.car.model,
                pricePerDay: widget.car.pricePerDay,
                distance: widget.car.distance,
                fuelCapacity: widget.car.fuelCapacity,
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppColors.tertiaryBgColor,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.containerShadowColor,
                            blurRadius: 5,
                            spreadRadius: 5,
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius: 40,
                            backgroundImage: AssetImage(AppImages.user),
                          ),
                          SizedBox(height: 10),
                          Text(
                            'John Doe',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            '\$4950',
                            style: TextStyle(
                              color: AppColors.tertiaryTextColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 20),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        context.pushNamed(
                          RouteNames.mapDetails,
                          extra: widget.car,
                        );
                      },
                      child: Container(
                        height: 170,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),

                          boxShadow: [
                            BoxShadow(
                              color: AppColors.containerShadowColor,
                              blurRadius: 5,
                              spreadRadius: 5,
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Transform.scale(
                            scale: _animation!.value,
                            alignment: Alignment.center,
                            child: Image.asset(
                              AppImages.map,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Container(
              padding: EdgeInsets.all(20),
              child: Column(
                children: [
                  MoreCard(
                    car: CarModels(
                      model: widget.car.model,
                      pricePerDay: widget.car.pricePerDay,
                      distance: widget.car.distance,
                      fuelCapacity: widget.car.fuelCapacity,
                    ),
                  ),
                  SizedBox(height: 5),
                  MoreCard(
                    car: CarModels(
                      model: widget.car.model,
                      pricePerDay: widget.car.pricePerDay,
                      distance: widget.car.distance,
                      fuelCapacity: widget.car.fuelCapacity,
                    ),
                  ),
                  SizedBox(height: 5),
                  MoreCard(
                    car: CarModels(
                      model: widget.car.model,
                      pricePerDay: widget.car.pricePerDay,
                      distance: widget.car.distance,
                      fuelCapacity: widget.car.fuelCapacity,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
