import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:rentis/data/models/car_models.dart';

class FirebaseCarDataSource {
  final FirebaseFirestore firestore;

  FirebaseCarDataSource({required this.firestore});

  Future<List<CarModels>> getCars() async {
    var snapshot = await firestore.collection('cars').get();
    return snapshot.docs.map((doc)=> CarModels.fromMap(doc.data())).toList();
  }
}