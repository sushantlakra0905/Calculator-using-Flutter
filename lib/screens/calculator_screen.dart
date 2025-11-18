import 'package:flutter/material.dart';
import '../widgets/calculator_button.dart';
import '../widgets/display_widget.dart';
import '../logic/calculator_logic.dart';
import '../core/constants.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final logic = CalculatorLogic();

  void onTap(String value) {
    setState(() {
      logic.handleInput(value);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            DisplayWidget(value: logic.state.display),

            const SizedBox(height: 20),

            buildRow(["AC", "DEL", "+/-", "÷"], colors: [
              AppColors.buttonLight,
              AppColors.buttonLight,
              AppColors.buttonLight,
              AppColors.operatorBlue
            ]),
            buildRow(["7", "8", "9", "×"],
                colors: [null, null, null, AppColors.operatorBlue]),
            buildRow(["4", "5", "6", "-"],
                colors: [null, null, null, AppColors.operatorBlue]),
            buildRow(["1", "2", "3", "+"],
                colors: [null, null, null, AppColors.operatorBlue]),
            buildRow(["%", "0", ".", "="],
                colors: [null, null, null, AppColors.operatorLightBlue]),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Row buildRow(List<String> buttons, {List<Color?>? colors}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: List.generate(buttons.length, (i) {
        return CalcButton(
          text: buttons[i],
          color: colors?[i] ?? AppColors.buttonDark,
          onTap: () => onTap(
            buttons[i] == "÷"
                ? "/"
                : buttons[i] == "×"
                ? "*"
                : buttons[i],
          ),
        );
      }),
    );
  }
}
