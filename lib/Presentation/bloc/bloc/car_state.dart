part of 'car_bloc.dart';


abstract class CarState {}
final class CarsLoading extends CarState {}

final class CarsLoaded extends CarState {
  final List<CarModels> cars;

  CarsLoaded(this.cars);
}

final class CarsError extends CarState {
  final String message;

  CarsError(this.message);
}
