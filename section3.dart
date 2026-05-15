import 'dart:io';

void main() {
  List<String> names = [];
  List<double> averages = [];

  print("Enter number of students:");
  int num = int.parse(stdin.readLineSync()!);

  for (int i = 0; i < num; i++) {
    print("Enter student name:");
    String name = stdin.readLineSync()!;

    print("Enter number of subjects:");
    int subjects = int.parse(stdin.readLineSync()!);

    double sum = 0;

    for (int j = 0; j < subjects; j++) {
      print("Enter grade:");
      double grade = double.parse(stdin.readLineSync()!);

      sum += grade;
    }

    double avg = sum / subjects;

    names.add(name);
    averages.add(avg);
  }

  while (true) {
    print("\n1- Show All Results");
    print("2- Search Student");
    print("3- Exit");

    int choice = int.parse(stdin.readLineSync()!);

    if (choice == 1) {
      for (int i = 0; i < names.length; i++) {
        print("\nName: ${names[i].toUpperCase()}");
        print("Average: ${averages[i].toStringAsFixed(2)}");

        if (averages[i] >= 90) {
          print("Grade: A");
        } else if (averages[i] >= 80) {
          print("Grade: B");
        } else if (averages[i] >= 70) {
          print("Grade: C");
        } else {
          print("Grade: F");
        }
      }
    } else if (choice == 2) {
      print("Enter student name:");
      String search = stdin.readLineSync()!;

      int index = names.indexOf(search);

      if (index != -1) {
        print("Average = ${averages[index].round()}");
      } else {
        print("Student not found");
      }
    } else if (choice == 3) {
      print("Program ended");
      break;
    } else {
      print("Invalid choice");
    }
  }
}
