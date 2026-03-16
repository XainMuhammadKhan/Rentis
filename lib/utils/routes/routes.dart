import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:rentis/Presentation/pages/mapDetailsPage.dart';
import 'route_names.dart';
import '../../Presentation/pages/onboarding_page.dart';
import '../../Presentation/pages/car_list_screen.dart';
import '../../Presentation/pages/car_details_page.dart';
import '../../data/models/car_models.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      name: RouteNames.onboarding,
      path: '/',
      builder: (context, state) => const OnboardingPage(),
    ),
    GoRoute(
      name: RouteNames.carList,
      path: '/car_list_screen',
      builder: (context, state) => CarListScreen(),
    ),
    // Car details route expects a CarModels instance in state.extra
    GoRoute(
      name: RouteNames.carDetails,
      path: '/car_details_page',
      builder: (context, state) {
        final extra = state.extra;
        if (extra is CarModels) {
          return CarDetailsPage(car: extra);
        }
        // If no valid extra provided, show an error page or redirect to list
        return Scaffold(
          appBar: AppBar(title: const Text('Car Details')),
          body: const Center(child: Text('No car data provided')),
        );
      },
    ),
    GoRoute(
  name: RouteNames.mapDetails,
  path: '/map',
  builder: (context, state) {
    final extra = state.extra;
    if (extra is CarModels) {
      return Mapdetailspage(car: extra);
    }
    return Scaffold(
          appBar: AppBar(title: const Text('Map Details')),
          body: const Center(child: Text('Oh Snap!')),
        );
  },
),
  ],
);
