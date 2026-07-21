import 'package:hive_flutter/hive_flutter.dart';
import 'package:bade_hive1/model/student_model.dart';

class StudentServices {
  final Box<Student> studentBox = Hive.box<Student>('studentBox');

  Future<void> addStudent(Student student) async {
    await studentBox.add(student);
  }

  List<Student> getStudent() {
    return studentBox.values.toList();
  }

  Future<void> updateStudent(int index, Student student) async {
    await studentBox.putAt(index, student);
  }

  Future<void> deleteStudent(int index) async {
    await studentBox.deleteAt(index);
  }
}
