import '../models/calculator_state.dart';

class CalculatorLogic {
  CalculatorState state = CalculatorState();

  void handleInput(String input) {
    // CLEAR
    if (input == "AC") {
      state = CalculatorState();
      return;
    }

    // DELETE
    if (input == "DEL") {
      if (state.operand.isNotEmpty) {
        state.operand = state.operand.substring(0, state.operand.length - 1);
        state.display = state.operand.isEmpty ? "0" : state.operand;
      }
      return;
    }

    // TOGGLE SIGN
    if (input == "+/-") {
      if (state.operand.isNotEmpty) {
        if (state.operand.startsWith("-")) {
          state.operand = state.operand.substring(1);
        } else {
          state.operand = "-${state.operand}";
        }
        state.display = state.operand;
      }
      return;
    }

    // OPERATOR
    if (["+", "-", "*", "/", "%"].contains(input)) {
      if (state.operand.isNotEmpty) {
        state.firstNumber = double.tryParse(state.operand) ?? 0;
      }

      state.operatorValue = input;
      state.display = "${state.firstNumber} $input";
      state.operand = "";
      return;
    }

    // EQUALS
    if (input == "=") {
      double second = double.tryParse(state.operand) ?? 0;
      double result = 0;

      switch (state.operatorValue) {
        case "+": result = state.firstNumber + second; break;
        case "-": result = state.firstNumber - second; break;
        case "*": result = state.firstNumber * second; break;
        case "/":
          result = second == 0 ? double.nan : state.firstNumber / second;
          break;
        case "%": result = state.firstNumber * second / 100; break;
      }

      state.display = result.toString();
      state.operand = state.display;
      state.firstNumber = 0;
      state.operatorValue = "";
      return;
    }

    // NUMBERS
    state.operand += input;
    state.display = state.operand;
  }
}
