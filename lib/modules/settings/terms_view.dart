import 'package:flutter/material.dart';

class TermsView extends StatelessWidget {
  const TermsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Terms & Conditions")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Terms of Service",
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 10),
            const Text(
              "1. Introduction\n"
              "By using this app, you agree to the following terms and conditions...\n\n"
              "2. Car Usage\n"
              "Cars must be returned in the same condition as rented. Fuel policy is full-to-full.\n\n"
              "3. Payments\n"
              "All payments are processed securely. Cancellations must be made 24 hours in advance.\n\n"
              "4. Liability\n"
              "The logic is not liable for traffic violations incurred during the rental period.",
              style: TextStyle(fontSize: 14, height: 1.4),
            ),
          ],
        ),
      ),
    );
  }
}
