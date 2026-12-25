import 'package:app2_unit_converter/main.dart';
import 'package:app2_unit_converter/models/course.dart';
import 'package:app2_unit_converter/models/units.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('converts metres to feet', () {
    final length = unitCategories[0].units;
    expect(convertUnit(1, length[0], length[1]), closeTo(3.2808, 0.0001));
  });

  test('converts Celsius to Fahrenheit', () {
    final temperature = unitCategories[2].units;
    expect(
      convertUnit(100, temperature[0], temperature[1]),
      closeTo(212, 0.0001),
    );
  });

  test('calculates GPA from units and grades', () {
    const courses = [
      Course(name: 'CSC 307', units: 3, grade: 'A'),
      Course(name: 'MTH 301', units: 2, grade: 'B'),
    ];
    expect(calculateGpa(courses), closeTo(4.6, 0.0001));
  });

  test('GPA is 0 with no courses', () {
    expect(calculateGpa([]), 0);
  });

  testWidgets('shows an error when the course is empty', (tester) async {
    await tester.pumpWidget(const CalculatorApp());
    await tester.tap(find.text('CGPA'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add course'));
    await tester.pump();
    expect(find.text('Enter a course'), findsOneWidget);
  });
}
