class CarModels {
  final String model;
  final double pricePerDay;
  final double distance;
  final double fuelCapacity;

  CarModels({
    required this.model,
    required this.pricePerDay,
    required this.distance,
    required this.fuelCapacity,
  });


  factory CarModels.fromMap(Map<String,dynamic> map) {
    return CarModels(
      model: map['model'], //as String,
      pricePerDay: map['pricePerDay'], //as double,
      distance: map['distance'], //as double,
      fuelCapacity: map['fuelCapacity'], //as double,
    );
  }
}


