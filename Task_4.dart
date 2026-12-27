class Student {
  String _name;
  String _studentId;
  double _grade;

  Student(this._name, this._studentId, this._grade);

  String get name => _name;
  String get studentId => _studentId;
  double get grade => _grade;

  set name(String newName) {
    if (newName.trim().isEmpty) {
      print('Error: Name cannot be empty.');
      return;
    }
    _name = newName;
  }

  set grade(double newGrade) {
    if (newGrade < 0 || newGrade > 100) {
      print('Error: Grade must be between 0 and 100.');
      return;
    }
    _grade = newGrade;
  }

  void displayDetails() {
    print('Name: $_name');
    print('Student ID: $_studentId');
    print('Grade: $_grade');
  }
}

void main() {
  Student student = Student('Abdelrahman', 'STU-2026', 85.0);
  student.displayDetails();

  student.name = 'Abdelrahman Mohammed';
  student.grade = 92.5;
  student.displayDetails();

  student.grade = 120;
  student.grade = -10;
  student.displayDetails();
}