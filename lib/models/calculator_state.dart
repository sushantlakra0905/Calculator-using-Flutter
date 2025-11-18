class CalculatorState {
  String display;
  String operand;
  double firstNumber;
  String operatorValue;

  CalculatorState({
    this.display = "0",
    this.operand = "",
    this.firstNumber = 0,
    this.operatorValue = "",
  });
}
