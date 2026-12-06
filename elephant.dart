import 'animal.dart';
import 'animal_types.dart';

class Elephant extends Animal {
  Elephant(super.name, super.age, super.gender, {super.weight})
      : super(type: AnimalType.mammal);

  @override
  void makeSound() => print('$name: Prrrrrr! (trumpet)');
}