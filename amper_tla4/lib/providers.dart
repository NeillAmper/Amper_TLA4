import 'package:riverpod/riverpod.dart';
import 'database.dart';
import 'controller.dart';
import 'models.dart';

final databaseProvider = Provider<StudentDatabase>((ref) {
  return StudentDatabase();
});

final enrollmentProvider =
    StateNotifierProvider<EnrollmentController, List<Student>>((ref) {
  final db = ref.watch(databaseProvider);
  return EnrollmentController(db);
});