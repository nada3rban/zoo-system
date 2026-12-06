import 'animal.dart';
import 'enclosure.dart';

class Zoo {
  String name;
  final List<Enclosure> enclosures;

  Zoo({required this.name, required this.enclosures});

  Iterable<Animal> get allAnimals => enclosures.expand((e) => e.animals);

  void addAnimal(Enclosure enclosure, Animal animal) {
    if (!enclosures.contains(enclosure)) {
      print('Enclosure "${enclosure.name}" does not belong to $name zoo.');
      return;
    }
    if (allAnimals.contains(animal)) {
      print('${animal.name} is already in the zoo.');
      return;
    }
    if (enclosure.addAnimal(animal)) {
      print('${animal.name} has been added to enclosure ${enclosure.name}.');
    } else {
      print('Enclosure ${enclosure.name} is full. Cannot add ${animal.name}.');
    }
  }

  void removeAnimal(Animal animal) {
    var removed = false;
    for (final enclosure in enclosures) {
      if (enclosure.removeAnimal(animal)) removed = true;
    }
    if (removed) {
      print('${animal.name} has been removed from the zoo.');
    } else {
      print('${animal.name} is not in the zoo.');
    }
  }

  void displayEnclosure(Enclosure enclosure) {
    print('Enclosure ${enclosure.name} '
        '(${enclosure.animals.length}/${enclosure.capacity}):');
    for (final animal in enclosure.animals) {
      print('  - ${animal.name}, Age: ${animal.age}');
    }
  }

  void displayAnimals() {
    print('Animals in $name Zoo:');
    for (final enclosure in enclosures) {
      displayEnclosure(enclosure);
    }
  }
}