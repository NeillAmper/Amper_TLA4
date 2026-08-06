import 'models.dart';

class StudentDatabase {
  final List<Student> _students = [
    Student(id: '1', name: 'Alice Smith', course: 'BS Computer Science'),
    Student(id: '2', name: 'Bob Jones', course: 'BS Information Technology'),
  ];

  List<Student> getStudents() {
    return List.from(_students);
  }

  void addStudent(Student student) {
    _students.add(student);
  }
}