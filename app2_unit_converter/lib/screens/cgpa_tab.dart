import 'package:flutter/material.dart';

class Course {
  Course(this.name, this.unit, this.grade);

  final String name;
  final int unit;
  final String grade;
}

class CgpaTab extends StatefulWidget {
  const CgpaTab({super.key});

  @override
  State<CgpaTab> createState() => _CgpaTabState();
}

class _CgpaTabState extends State<CgpaTab> with AutomaticKeepAliveClientMixin {
  final formKey = GlobalKey<FormState>();
  final nameInput = TextEditingController();
  final unitInput = TextEditingController();
  final Map<String, int> points = {
    'A': 5,
    'B': 4,
    'C': 3,
    'D': 2,
    'E': 1,
    'F': 0,
  };
  final List<Course> courses = [];
  String grade = 'A';

  // Keeps the course list when switching tabs
  @override
  bool get wantKeepAlive => true;

  double get gpa {
    int totalUnits = 0;
    int totalPoints = 0;
    for (final course in courses) {
      totalUnits += course.unit;
      totalPoints += course.unit * points[course.grade]!;
    }
    return totalUnits == 0 ? 0 : totalPoints / totalUnits;
  }

  void addCourse() {
    if (!formKey.currentState!.validate()) return;
    setState(() {
      courses.add(
        Course(nameInput.text.trim(), int.parse(unitInput.text), grade),
      );
    });
    nameInput.clear();
    unitInput.clear();
  }

  @override
  void dispose() {
    nameInput.dispose();
    unitInput.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Form(
        key: formKey,
        child: Column(
          children: [
            TextFormField(
              controller: nameInput,
              decoration: const InputDecoration(labelText: 'Course code'),
              validator: (text) =>
                  (text ?? '').trim().isEmpty ? 'Enter the course code' : null,
            ),
            TextFormField(
              controller: unitInput,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Credit unit'),
              validator: (text) {
                final unit = int.tryParse(text ?? '');
                if (unit == null || unit <= 0) {
                  return 'Enter a whole number above 0';
                }
                return null;
              },
            ),
            DropdownButton<String>(
              value: grade,
              isExpanded: true,
              items: points.keys
                  .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                  .toList(),
              onChanged: (value) => setState(() => grade = value!),
            ),
            ElevatedButton(
              onPressed: addCourse,
              child: const Text('Add course'),
            ),
            const SizedBox(height: 16),
            Text(
              'GPA: ${gpa.toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 22),
            ),
            for (final course in courses)
              Card(
                child: ListTile(
                  title: Text(course.name),
                  subtitle: Text('${course.unit} units, grade ${course.grade}'),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => setState(() => courses.remove(course)),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
