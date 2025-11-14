enum TempUnit { celsius, fahrenheit, kelvin }


class TempConverter {
static double toCelsius(double value, TempUnit from) {
switch (from) {
case TempUnit.celsius:
return value;
case TempUnit.fahrenheit:
return (value - 32) * 5 / 9;
case TempUnit.kelvin:
return value - 273.15;
}
}


static double convert(double value, TempUnit from, TempUnit to) {
final c = toCelsius(value, from);
switch (to) {
case TempUnit.celsius:
return c;
case TempUnit.fahrenheit:
return c * 9 / 5 + 32;
case TempUnit.kelvin:
return c + 273.15;
}
}
}