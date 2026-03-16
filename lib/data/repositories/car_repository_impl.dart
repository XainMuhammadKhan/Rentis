import 'package:firebase_core/firebase_core.dart';
import 'package:rentis/data/datasources/firebase_car_data_source.dart';
import 'package:rentis/data/models/car_models.dart';
import 'package:rentis/domain/repositories/car_repository.dart';

class CarRepositoryImpl implements CarRepository {
  final FirebaseCarDataSource dataSource;
  CarRepositoryImpl(this.dataSource);

  @override
  Future<List<CarModels>> getCars() {
    return dataSource.getCars();
  }
}
