import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rentis/Presentation/bloc/bloc/car_bloc.dart';
import 'package:rentis/Presentation/pages/car_list_screen.dart';
import 'package:rentis/firebase_options.dart';
import 'package:rentis/Presentation/pages/onboarding_page.dart';
import 'package:rentis/injection_container.dart';
import 'package:rentis/utils/Colors.dart';
import 'package:rentis/utils/Fonts.dart';
import 'package:rentis/utils/routes/routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  initInjection();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_)=>getIt<CarBloc>()..add(loadCars()),
      child: MaterialApp.router(
        routerConfig: appRouter,
        theme: ThemeData(
          fontFamily: AppFonts.montserrat,
          scaffoldBackgroundColor: AppColors.scaffoldColor,
          appBarTheme: AppBarTheme(
            iconTheme: IconThemeData(color: AppColors.secondaryTextColor),
            titleTextStyle: TextStyle(
              color: AppColors.secondaryTextColor,
              fontSize: 20,
              fontWeight: FontWeight.bold,
              fontFamily: AppFonts.montserrat,
            ),
            backgroundColor: AppColors.scaffoldColor,
            foregroundColor: AppColors.primaryTextColor,
          ),
        ),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
