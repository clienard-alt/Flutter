import 'package:hive/hive.dart';

part 'student.g.dart';

@HiveType(typeId: 0)
class Student extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  String email;

  @HiveField(3)
  String phone;

  @HiveField(4)
  String course;

  @HiveField(5)
  int age;

  @HiveField(6)
  String address;

  @HiveField(7)
  DateTime enrollmentDate;

  Student({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.course,
    required this.age,
    required this.address,
    required this.enrollmentDate,
  });

  Student copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    String? course,
    int? age,
    String? address,
    DateTime? enrollmentDate,
  }) {
    return Student(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      course: course ?? this.course,
      age: age ?? this.age,
      address: address ?? this.address,
      enrollmentDate: enrollmentDate ?? this.enrollmentDate,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'course': course,
      'age': age,
      'address': address,
      'enrollmentDate': enrollmentDate.toIso8601String(),
    };
  }

  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      course: json['course'],
      age: json['age'],
      address: json['address'],
      enrollmentDate: DateTime.parse(json['enrollmentDate']),
    );
  }

  @override
  String toString() {
    return 'Student{id: $id, name: $name, email: $email, phone: $phone, course: $course, age: $age, address: $address, enrollmentDate: $enrollmentDate}';
  }
}
