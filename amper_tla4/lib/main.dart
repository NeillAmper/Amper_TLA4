import 'dart:io';
import 'package:riverpod/riverpod.dart';
import 'providers.dart';

void main() {
  final container = ProviderContainer();

  print("=== SYSTEM BOOT: ENROLLMENT PORTAL ===");

  bool running = true;

  while (running) {
    print("======================================");
    print(" STUDENT ENROLLMENT SYSTEM");
    print("======================================");
    print(" 1. View Enrolled Students");
    print(" 2. Enroll New Student (Form Input)");
    print(" 3. Exit Portal");
    print("======================================");
    stdout.write("Select an option (1-3): ");

    String? choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        final students = container.read(enrollmentProvider);
        print("\n--- CURRENTLY ENROLLED STUDENTS ---");
        for (int i = 0; i < students.length; i++) {
          print(" [${i + 1}] ${students[i].name} (${students[i].course})");
        }
        print("-----------------------------------\n");
        break;

      case '2':
        print("\n--- NEW ENROLLMENT FORM ---");
        stdout.write("Enter Student Name: ");
        String? name = stdin.readLineSync() ?? '';

        stdout.write("Enter Course (e.g., BSCS, BSIT): ");
        String? course = stdin.readLineSync() ?? '';

        if (name.isNotEmpty && course.isNotEmpty) {
          container.read(enrollmentProvider.notifier).enrollStudent(name, course);
          print("\n[System] Success! $name enrolled in $course!\n");
        } else {
          print("\n[System] Error: Name and Course cannot be empty.\n");
        }
        break;

      case '3':
        print("\nShutting down Enrollment Portal. Goodbye!");
        running = false;
        container.dispose();
        break;

      default:
        print("\n[System] Invalid selection. Please try again.\n");
    }
  }
}