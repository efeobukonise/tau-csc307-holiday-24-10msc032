const gradePoints = {'A': 5, 'B': 4, 'C': 3, 'D': 2, 'E': 1, 'F': 0};

class Course {
  final String name;
  final int units;
  final String grade;

  const Course({required this.name, required this.units, required this.grade});

  int get points => units * (gradePoints[grade] ?? 0);
}

// GPA = total grade points / total credit units
double calculateGpa(List<Course> courses) {
  var totalUnits = 0;
  var totalPoints = 0;
  for (final course in courses) {
    totalUnits += course.units;
    totalPoints += course.points;
  }
  return totalUnits == 0 ? 0 : totalPoints / totalUnits;
}
