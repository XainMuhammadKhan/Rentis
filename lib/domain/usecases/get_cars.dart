import 'package:rentis/data/models/car_models.dart';
import 'package:rentis/domain/repositories/car_repository.dart';

class GetCars {
  final CarRepository carRepository;

  GetCars(this.carRepository);

  Future<List<CarModels>> call() async {
    return await carRepository.getCars();
  }
}