import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/calculator_controller.dart';
import '../widget/widgetbutton.dart';
import '../widget/textfield.dart';

class CalculatorPage extends StatelessWidget {
  CalculatorPage({super.key});
  final CalculatorController calculatorController = Get.put(
    CalculatorController(),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Textfield(
              hint: "Angka 1",
              controller: calculatorController.txtangka1,
            ),
            const SizedBox(height: 10),
            Textfield(
              hint: "Angka 2",
              controller: calculatorController.txtangka2,
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                CustomButton(
                  text: "+",
                  onPressed: calculatorController.tambah,
                  color: Colors.blue,
                  textColor: Colors.white,
                ),
                CustomButton(
                  text: "-",
                  onPressed: calculatorController.kurang,
                  color: Colors.blue,
                  textColor: Colors.white,
                ),
                CustomButton(
                  text: "×",
                  onPressed: calculatorController.kali,
                  color: Colors.blue,
                  textColor: Colors.white,
                ),
                CustomButton(
                  text: "÷",
                  onPressed: calculatorController.bagi,
                  color: Colors.blue,
                  textColor: Colors.white,
                ),
              ],
            ),
            const SizedBox(height: 20),
            Obx(
              () => Text(
                "Hasil: ${calculatorController.hasil.value}",
                style: const TextStyle(fontSize: 20),
              ),
            ),
            const SizedBox(height: 20),
            CustomButton(
              text: "Clear",
              onPressed: calculatorController.clear,
              color: Colors.red,
              textColor: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}
