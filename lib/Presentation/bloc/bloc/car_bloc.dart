import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:rentis/data/models/car_models.dart';
import 'package:rentis/domain/usecases/get_cars.dart';

part 'car_event.dart';
part 'car_state.dart';

class CarBloc extends Bloc<CarEvent, CarState> {
  final GetCars getCars;

  CarBloc({required this.getCars}) : super(CarsLoading()) {
    on<loadCars>((event, emit) async {
      emit(CarsLoading());

      try {
        final cars = await getCars.call();
        emit(CarsLoaded(cars));
      } catch (e) {
        emit(CarsError(e.toString()));
      }
    });
  }
}
