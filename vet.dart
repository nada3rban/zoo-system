import 'animal.dart';
import 'employee.dart';
import 'employee_types.dart';

class Vet extends Employee {
  Vet({required super.name}) : super(employeeType: EmployeeType.vet);

  void checkUp(Animal animal) {
    print('Dr. $name checked ${animal.name}: age ${animal.age}, '
        'weight ${animal.weight} kg. Everything looks good.');
  }
}