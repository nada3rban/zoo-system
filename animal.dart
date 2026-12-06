import 'animal_gender.dart';
import 'animal_types.dart';

abstract class Animal {
  String name;
  int age;
  final AnimalGender gender;
  final AnimalType type;

  double _weight = 1;

  Animal(
    this.name,
    this.age,
    this.gender, {
    required this.type,
    double weight = 1,
  }) {
    this.weight = weight;
  }

  double get weight => _weight;

  set weight(double value) {
    if (value <= 0) {
      print('Invalid weight for $name: weight must be greater than 0.');
      return;
    }
    _weight = value;
  }

  void makeSound();

  @override
  String toString() => '$name (${type.name}, age $age, $weight kg)';
}