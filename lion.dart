import 'animal.dart';
import 'animal_types.dart';

class Lion extends Animal {
  Lion(super.name, super.age, super.gender, {super.weight})
      : super(type: AnimalType.mammal);

  @override
  void makeSound() => print('$name: Roaaar!');
}