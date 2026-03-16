import 'package:rentis/data/models/car_models.dart';

abstract class CarRepository {
  Future<List<CarModels>> getCars();
  
}