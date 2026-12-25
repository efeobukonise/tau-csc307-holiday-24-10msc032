class Student {
  final String fullName;
  final String initials;
  final String matricNumber;
  final String department;
  final String level;
  final String bio;
  final String email;
  final String phone;
  final String github;

  const Student({
    required this.fullName,
    required this.initials,
    required this.matricNumber,
    required this.department,
    required this.level,
    required this.bio,
    required this.email,
    required this.phone,
    required this.github,
  });
}

const currentStudent = Student(
  fullName: 'Efe Obukonise',
  initials: 'EO',
  matricNumber: '24/10MSC032',
  department: 'Computer Science',
  level: '300 Level',
  bio:
      'Computer Science student, 3D character artist and '
      'drone show designer based in Lagos.',
  email: 'obukoniseefe8@gmail.com',
  phone: '09061150474',
  github: '@efeobukonise',
);
