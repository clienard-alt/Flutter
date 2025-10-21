import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:student_record_system/main.dart';
import 'package:student_record_system/models/student.dart';

void main() {
  group('Student Record System Tests', () {
    testWidgets('App launches successfully', (WidgetTester tester) async {
      // Build our app and trigger a frame.
      await tester.pumpWidget(const MyApp());

      // Verify that the app title is displayed
      expect(find.text('Student Record System'), findsOneWidget);
    });

    testWidgets('Home screen displays correctly', (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      // Verify home screen elements
      expect(find.text('Welcome to Student Record System'), findsOneWidget);
      expect(find.text('View All Students'), findsOneWidget);
      expect(find.text('Add Student'), findsOneWidget);
    });
  });

  group('Student Model Tests', () {
    test('Student model creates correctly', () {
      final student = Student(
        id: '1',
        name: 'John Doe',
        email: 'john@example.com',
        phone: '1234567890',
        course: 'Computer Science',
        age: 20,
        address: '123 Main St',
        enrollmentDate: DateTime.now(),
      );

      expect(student.name, 'John Doe');
      expect(student.email, 'john@example.com');
      expect(student.course, 'Computer Science');
    });

    test('Student copyWith works correctly', () {
      final originalStudent = Student(
        id: '1',
        name: 'John Doe',
        email: 'john@example.com',
        phone: '1234567890',
        course: 'Computer Science',
        age: 20,
        address: '123 Main St',
        enrollmentDate: DateTime.now(),
      );

      final updatedStudent = originalStudent.copyWith(
        name: 'Jane Doe',
        age: 21,
      );

      expect(updatedStudent.name, 'Jane Doe');
      expect(updatedStudent.age, 21);
      expect(updatedStudent.email, originalStudent.email);
    });

    test('Student toJson and fromJson work correctly', () {
      final originalStudent = Student(
        id: '1',
        name: 'John Doe',
        email: 'john@example.com',
        phone: '1234567890',
        course: 'Computer Science',
        age: 20,
        address: '123 Main St',
        enrollmentDate: DateTime(2023, 1, 1),
      );

      final json = originalStudent.toJson();
      final fromJsonStudent = Student.fromJson(json);

      expect(fromJsonStudent.name, originalStudent.name);
      expect(fromJsonStudent.email, originalStudent.email);
      expect(fromJsonStudent.course, originalStudent.course);
    });
  });
}
