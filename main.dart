import 'animal_gender.dart';
import 'elephant.dart';
import 'enclosure.dart';
import 'keeper.dart';
import 'lion.dart';
import 'manager.dart';
import 'parrot.dart';
import 'vet.dart';
import 'zoo.dart';

void main() {
  final tantaZoo = Zoo(name: 'Tanta', enclosures: [
    Enclosure(name: '1', capacity: 5, animals: [
      Lion('Simba', 10, AnimalGender.male, weight: 190),
      Lion('Nala', 8, AnimalGender.female, weight: 130),
      Lion('Mufasa', 12, AnimalGender.male, weight: 200),
      Lion('Scar', 9, AnimalGender.male, weight: 185),
    ]),
    Enclosure(name: '2', capacity: 5, animals: [
      Elephant('Jumbo', 20, AnimalGender.male, weight: 5000),
      Elephant('Dumbo', 15, AnimalGender.male, weight: 4200),
      Parrot('Zazu', 4, AnimalGender.male, weight: 1.2),
      Parrot('Rio', 6, AnimalGender.female, weight: 0.9),
    ]),
    Enclosure(name: '3', capacity: 5, animals: [
      Lion('Kovu', 3, AnimalGender.male, weight: 120),
      Lion('Kiara', 2, AnimalGender.female, weight: 90),
      Lion('Vitani', 4, AnimalGender.female, weight: 110),
      Lion('Nuka', 1, AnimalGender.male, weight: 70),
    ]),
  ]);

  final manager = Manager(name: 'Mortada Mansour');
  final keeper = Keeper(name: 'Sayed');
  final vet = Vet(name: 'Eyad');

  print('--- Salaries ---');
  manager.setEmployeeSalary(keeper, 8000);
  manager.setEmployeeSalary(vet, 12000);
  manager.setEmployeeSalary(keeper, -5);

  print('\n--- Challenge 1: add an animal to enclosure 3 ---');
  final enclosure3 = tantaZoo.enclosures[2];
  print('Before:');
  tantaZoo.displayEnclosure(enclosure3);

  manager.addAnimalToZoo(
    tantaZoo,
    enclosure3,
    Lion('Sarabi', 7, AnimalGender.female, weight: 125),
  );

  print('After:');
  tantaZoo.displayEnclosure(enclosure3);

  manager.addAnimalToZoo(
    tantaZoo,
    enclosure3,
    Lion('Extra', 2, AnimalGender.male, weight: 80),
  );

  manager.addAnimalToZoo(
    tantaZoo,
    Enclosure(name: '3', capacity: 5),
    Lion('Ghost', 2, AnimalGender.male),
  );

  print('\n--- Challenge 4: encapsulation ---');
  try {
    enclosure3.animals.add(Lion('Hacker', 1, AnimalGender.male));
  } catch (e) {
    print('Blocked: $e');
  }

  print('\n--- Challenge 2: every animal makes its own sound ---');
  for (final animal in tantaZoo.allAnimals) {
    animal.makeSound();
  }

  print('\n--- Challenge 6: feeding ---');
  final simba = tantaZoo.enclosures[0].animals.first;
  keeper.feedAnimal(simba);
  simba.weight = -10;

  print('\n--- Challenge 5: check-up ---');
  vet.checkUp(simba);

  print('\n--- Challenge 7: all animals ---');
  tantaZoo.displayAnimals();

  print('\n--- Remove ---');
  tantaZoo.removeAnimal(simba);
  tantaZoo.removeAnimal(simba);
}