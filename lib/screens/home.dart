import 'package:flutter/material.dart';
import 'package:bade_hive1/model/student_model.dart';
import 'package:bade_hive1/services/student_services.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final nameController = TextEditingController();
  final ageController = TextEditingController();
  final courseController = TextEditingController();
  final StudentServices services = StudentServices();
  List<Student> students = [];

  void loadStudent() {
    students = services.getStudent();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    loadStudent();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text("Home")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Name",
              ),
            ),

            SizedBox(height: 10),

            TextField(
              controller: ageController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Age",
              ),
            ),
            SizedBox(height: 10),

            TextField(
              controller: courseController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Course",
              ),
            ),
            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () async {
                Student student = Student(
                  name: nameController.text,
                  age: int.parse(ageController.text),
                  course: courseController.text,
                );

                await services.addStudent(student);
                loadStudent();

                nameController.clear();
                ageController.clear();
                courseController.clear();
              },
              child: Text("Add Student"),
            ),

            SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: students.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(students[index].name),
                    subtitle: Text(
                      "Age: ${students[index].age} - Course:${students[index].course}",
                    ),
                    trailing: IconButton(
                      onPressed: () async {
                        await services.deleteStudent(index);
                        loadStudent();
                      },
                      icon: Icon(Icons.delete),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
