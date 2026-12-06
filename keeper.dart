import 'animal.dart';
import 'employee.dart';
import 'employee_types.dart';

class Keeper extends Employee {
  Keeper({required super.name}) : super(employeeType: EmployeeType.keeper);

  void feedAnimal(Animal animal) {
    animal.weight += 0.5;
    print('${animal.name} has been fed. New weight: ${animal.weight} kg.');
  }
}