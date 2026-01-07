import 'package:flutter/material.dart';
import 'package:get/get.dart';

class InstallmentController extends GetxController {
  final RxDouble carPrice = 0.0.obs;
  final RxDouble downPayment = 0.0.obs;
  final RxInt months = 12.obs;
  final RxDouble interestRate = 5.0.obs;

  double get monthlyPayment {
    if (carPrice.value <= 0) return 0.0;
    double principal = carPrice.value - downPayment.value;
    if (principal <= 0) return 0.0;

    // Formula: M = P [ i(1 + i)^n ] / [ (1 + i)^n – 1 ]
    // Simplified logic:
    // Simplified simple interest for demo if needed, but amortized is better.
    // Let's use simple logic: (Principal + Interest) / months

    double totalInterest =
        principal * (interestRate.value / 100) * (months.value / 12);
    return (principal + totalInterest) / months.value;
  }
}

class InstallmentView extends StatelessWidget {
  const InstallmentView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(InstallmentController());

    return Scaffold(
      appBar: AppBar(title: const Text("Installment Calculator")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Text(
                      "Monthly Payment",
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 10),
                    Obx(
                      () => Text(
                        "\$${controller.monthlyPayment.toStringAsFixed(2)}",
                        style: Theme.of(context).textTheme.displaySmall
                            ?.copyWith(
                              color: Theme.of(context).colorScheme.primary,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            _buildTextField(
              "Car Price",
              (v) => controller.carPrice.value = double.tryParse(v) ?? 0,
            ),
            _buildTextField(
              "Down Payment",
              (v) => controller.downPayment.value = double.tryParse(v) ?? 0,
            ),
            _buildTextField(
              "Interest Rate (%)",
              (v) => controller.interestRate.value = double.tryParse(v) ?? 0,
              initial: "5.0",
            ),

            const SizedBox(height: 20),
            Text(
              "Duration (Months):",
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Obx(
              () => DropdownButton<int>(
                value: controller.months.value,
                isExpanded: true,
                items: [12, 24, 36, 48, 60].map((int value) {
                  return DropdownMenuItem<int>(
                    value: value,
                    child: Text("$value Months"),
                  );
                }).toList(),
                onChanged: (v) => controller.months.value = v!,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(
    String label,
    Function(String) onChanged, {
    String? initial,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextField(
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        onChanged: onChanged,
        controller: initial != null
            ? TextEditingController(text: initial)
            : null,
      ),
    );
  }
}
