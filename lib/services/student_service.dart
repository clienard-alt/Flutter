import 'package:hive_flutter/hive_flutter.dart';
import '../models/student.dart';

class StudentService {
  static const String _boxName = 'students';
  late Box<Student> _box;

  Future<void> init() async {
    _box = Hive.box<Student>(_boxName);
  }

  // Create a new student
  Future<void> addStudent(Student student) async {
    await _box.put(student.id, student);
  }

  // Read all students
  List<Student> getAllStudents() {
    return _box.values.toList();
  }

  // Read a specific student by ID
  Student? getStudentById(String id) {
    return _box.get(id);
  }

  // Update an existing student
  Future<void> updateStudent(Student student) async {
    await _box.put(student.id, student);
  }

  // Delete a student
  Future<void> deleteStudent(String id) async {
    await _box.delete(id);
  }

  // Search students by name
  List<Student> searchStudentsByName(String name) {
    return _box.values
        .where((student) => 
            student.name.toLowerCase().contains(name.toLowerCase()))
        .toList();
  }

  // Search students by course
  List<Student> searchStudentsByCourse(String course) {
    return _box.values
        .where((student) => 
            student.course.toLowerCase().contains(course.toLowerCase()))
        .toList();
  }

  // Get students count
  int getStudentsCount() {
    return _box.length;
  }

  // Clear all students
  Future<void> clearAllStudents() async {
    await _box.clear();
  }

  // Get students stream for real-time updates
  Stream<BoxEvent> getStudentsStream() {
    return _box.watch();
  }
}
