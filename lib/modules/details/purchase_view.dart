import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_car_rental/modules/details/purchase_controller.dart';

class PurchaseView extends StatelessWidget {
  const PurchaseView({super.key});

  @override
  Widget build(BuildContext context) {
    // We can use Get.put directly here for simplicity since it's a modal/sub-page usually
    final controller = Get.put(PurchaseController());

    return Scaffold(
      appBar: AppBar(title: const Text("Complete Purchase")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: controller.formKey,
          child: Column(
            children: [
              Text(
                "You are purchasing: ${controller.car.modelId ?? 'Car'}",
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 20),

              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Full Name',
                  border: OutlineInputBorder(),
                ),
                validator: (v) => v!.isEmpty ? 'Required' : null,
                onSaved: (v) => controller.name = v!,
              ),
              const SizedBox(height: 16),

              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Phone Number',
                  border: OutlineInputBorder(),
                ),
                validator: (v) => v!.length < 8 ? 'Invalid phone' : null,
                onSaved: (v) => controller.phone = v!,
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 16),

              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                    !GetUtils.isEmail(v!) ? 'Invalid Number' : null,
                onSaved: (v) => controller.email = v!,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 32),

              Obx(
                () => SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: controller.isSubmitting.value
                        ? null
                        : controller.submitOrder,
                    child: controller.isSubmitting.value
                        ? const CircularProgressIndicator()
                        : const Text("Confirm Purchase"),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
