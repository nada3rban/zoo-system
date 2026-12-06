import 'animal.dart';
import 'employee.dart';
import 'employee_types.dart';
import 'enclosure.dart';
import 'zoo.dart';

class Manager extends Employee {
  Manager({required super.name}) : super(employeeType: EmployeeType.manager);

  void setEmployeeSalary(Employee employee, double salary) {
    employee.salary = salary;
    print("${employee.name}'s salary has been set to \$${employee.salary}.");
  }

  void addAnimalToZoo(Zoo zoo, Enclosure enclosure, Animal animal) {
    zoo.addAnimal(enclosure, animal);
  }
}