import 'package:riverpod/riverpod.dart';
import 'models.dart';
import 'database.dart';

class EnrollmentController extends StateNotifier<List<Student>> {
  final StudentDatabase _database;

  EnrollmentController(this._database) : super([]) {
    loadStudents();
  }

  void loadStudents() {
    state = _database.getStudents();
  }

  void enrollStudent(String name, String course) {
    final newStudent = Student(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      course: course,
    );
    _database.addStudent(newStudent);
    state = _database.getStudents();
  }
}