class Unit {
  final String name;
  final double factor;
  final double offset;

  const Unit(this.name, this.factor, [this.offset = 0]);
}

class UnitCategory {
  final String name;
  final List<Unit> units;
  final bool allowsNegative;

  const UnitCategory(this.name, this.units, {this.allowsNegative = false});
}

// Each unit converts to its category's base unit:
// base = value * factor + offset
const unitCategories = [
  UnitCategory('Length', [
    Unit('Metres (m)', 1),
    Unit('Feet (ft)', 0.3048),
    Unit('Centimetres (cm)', 0.01),
  ]),
  UnitCategory('Weight', [
    Unit('Kilograms (kg)', 1),
    Unit('Pounds (lb)', 0.45359237),
    Unit('Grams (g)', 0.001),
  ]),
  UnitCategory('Temperature', [
    Unit('Celsius (°C)', 1),
    Unit('Fahrenheit (°F)', 5 / 9, -160 / 9),
  ], allowsNegative: true),
];

double convertUnit(double value, Unit from, Unit to) {
  final base = value * from.factor + from.offset;
  return (base - to.offset) / to.factor;
}
