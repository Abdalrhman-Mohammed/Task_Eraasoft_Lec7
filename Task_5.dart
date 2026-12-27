class Employee {
  String name;
  String employeeId;
  double _salary;

  Employee(this.name, this.employeeId, this._salary);

  double get salary => _salary;

  set salary(double newSalary) {
    if (newSalary < 0) {
      print('Error: Salary cannot be negative.');
      return;
    }
    _salary = newSalary;
  }

  void displayRole() {
    print('I am an Employee');
  }

  void displayInfo() {
    print('Name: $name');
    print('ID: $employeeId');
    print('Salary: $_salary');
  }
}

class Manager extends Employee {
  int teamSize;

  Manager(super.name, super.employeeId, super.salary, this.teamSize);

  @override
  void displayRole() {
    print('I am a Manager');
  }

  @override
  void displayInfo() {
    super.displayInfo();
    print('Team Size: $teamSize');
  }
}

class Developer extends Employee {
  String programmingLanguage;

  Developer(
    super.name,
    super.employeeId,
    super.salary,
    this.programmingLanguage,
  );

  @override
  void displayRole() {
    print('I am a Developer');
  }

  @override
  void displayInfo() {
    super.displayInfo();
    print('Programming Language: $programmingLanguage');
  }
}

void main() {
  Manager manager = Manager('Ahmed', 'MGR-01', 25000.0, 8);
  Developer dev1 = Developer(
    'Abdelrahman',
    'DEV-01',
    15000.0,
    'Dart & Flutter',
  );
  Developer dev2 = Developer(
    'Ziad',
    'DEV-02',
    16000.0,
    'JavaScript',
  );

  manager.displayInfo();
  manager.displayRole();
  print('---');

  dev1.displayInfo();
  dev1.displayRole();
  print('---');

  dev2.displayInfo();
  dev2.displayRole();
}