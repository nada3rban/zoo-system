import 'animal.dart';
import 'animal_types.dart';

class Parrot extends Animal {
  Parrot(super.name, super.age, super.gender, {super.weight})
      : super(type: AnimalType.bird);

  @override
  void makeSound() => print('$name: Squawk! Hello!');
}