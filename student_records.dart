import 'dart:io';

void main() {
  List<Map<String, dynamic>> studentInfo = [];

  while (true) {
    print('\nEnter student name (or type "exit" to stop):');
    String name = stdin.readLineSync()!;
    if (name.toLowerCase() == 'exit') break;

    print('Enter student ID:');
    String id = stdin.readLineSync()!;

    // Check for duplicate ID
    bool idExists = studentInfo.any((student) => student['id'] == id);
    if (idExists) {
      print('This ID already exists. Try again.');
      continue;
    }

    print('Enter student score:');
    double score = double.parse(stdin.readLineSync()!);

    String grade;
    if (score >= 80 && score <= 100) {
      grade = 'A+';
    } else if (score >= 70 && score <= 79) {
      grade = 'A';
    } else if (score >= 60 && score <= 69) {
      grade = 'A-';
    } else if (score >= 50 && score <= 59) {
      grade = 'B';
    } else if (score >= 40 && score <= 49) {
      grade = 'C';
    } else if (score >= 33 && score <= 39) {
      grade = 'D';
    } else if (score >= 0 && score <= 32) {
      grade = 'F';
    } else {
      grade = 'Invalid';
    }

    studentInfo.add({
      'name': name,
      'id': id,
      'score': score,
      'grade': grade,
    });
  }

  // Sort students by score (descending)
  studentInfo.sort((a, b) => b['score'].compareTo(a['score']));


  for (var student in studentInfo) {
    print('Name: ${student['name']}, ID: ${student['id']}, Score: ${student['score']}, Grade: ${student['grade']}');

  }


}
