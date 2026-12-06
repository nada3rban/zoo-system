import 'animal.dart';

class Enclosure {
  final String name;
  final int capacity;

  final List<Animal> _animals;

  Enclosure({
    required this.name,
    required this.capacity,
    List<Animal> animals = const [],
  }) : _animals = List.of(animals) {
    if (_animals.length > capacity) {
      throw ArgumentError(
        'Enclosure $name: ${_animals.length} animals do not fit in capacity $capacity.',
      );
    }
  }

  List<Animal> get animals => List.unmodifiable(_animals);

  bool get isFull => _animals.length >= capacity;

  bool contains(Animal animal) => _animals.contains(animal);

  bool addAnimal(Animal animal) {
    if (isFull) return false;
    _animals.add(animal);
    return true;
  }

  bool removeAnimal(Animal animal) => _animals.remove(animal);
}