class Student {
  final String fullName;
  final String initials;
  final String matricNumber;
  final String department;
  final String level;
  final String bio;

  const Student({
    required this.fullName,
    required this.initials,
    required this.matricNumber,
    required this.department,
    required this.level,
    required this.bio,
  });
}

const currentStudent = Student(
  fullName: 'Efe Obukonise',
  initials: 'EO',
  matricNumber: '24/10MSC032',
  department: 'Computer Science',
  level: '300 Level',
  bio: 'Computer Science student, 3D character artist and '
      'drone show designer based in Lagos.',
);