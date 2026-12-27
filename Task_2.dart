class Employee {
  String _name;
  String _employeeId;
  double _salary;
  String _department;

  Employee(this._name, this._employeeId, this._salary, this._department);

  String get name => _name;
  String get employeeId => _employeeId;
  double get salary => _salary;
  String get department => _department;

  set salary(double newSalary) {
    if (newSalary < 0) {
      print('Error: Salary cannot be negative.');
      return;
    }
    _salary = newSalary;
  }

  void displayInfo() {
    print('Name: $_name');
    print('Employee ID: $_employeeId');
    print('Department: $_department');
    print('Salary: $_salary');
  }

  void increaseSalary(double amount) {
    if (amount <= 0) {
      print('Error: Increase amount must be greater than zero.');
      return;
    }
    _salary += amount;
    print('Salary increased by $amount. New salary: $_salary');
  }
}

void main() {
  Employee emp = Employee(
    'Abdelrahman',
    'EMP-101',
    12000.0,
    'Flutter Development',
  );

  emp.displayInfo();

  emp.increaseSalary(2000);
  emp.increaseSalary(-500);

  emp.salary = -1000;
  emp.salary = 15000;

  emp.displayInfo();
}