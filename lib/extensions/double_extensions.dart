extension DoubleFormat on double {
  String withoutTrailingZeros(int numberOfDecimals) {
    return this % 1 == 0
        ? toInt().toString()
        : toStringAsFixed(numberOfDecimals);
  }

  double roundDouble(int decimalPlaces) {
    return double.parse(toStringAsFixed(decimalPlaces));
  }
}
