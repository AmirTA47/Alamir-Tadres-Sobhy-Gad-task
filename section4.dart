void main() {
  Set<String> students = {"Ahmed", "Ali", "Mona"};

  addStudent(students, "Sara");

  print("Students:");

  students.forEach((s) {
    print(s);
  });

  Set<String> newStudents = {"Omar", "Nada"};

  Set<String> allStudents = {...students, ...newStudents};

  print("\nAll Students:");
  print(allStudents);
  Map<String, List<double>> grades = {};

  addCourse(grades, "Alamir", 90);
  addCourse(grades, "Mario", 80);
  addCourse(grades, "John", 70);

  print("\nAverage Grades:");

  grades.forEach((name, g) {
    print("$name : ${averageGrade(g)}");
  });
}

void addStudent(Set<String> students, String name) {
  students.add(name);
}

void addCourse(Map<String, List<double>> grades, String name, double grade) {
  if (!grades.containsKey(name)) {
    grades[name] = [];
  }

  grades[name]!.add(grade);
}

double averageGrade(List<double> grades) {
  double sum = 0;

  grades.forEach((g) {
    sum += g;
  });

  return sum / grades.length;
}
