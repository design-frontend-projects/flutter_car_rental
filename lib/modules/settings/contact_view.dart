import 'package:flutter/material.dart';

class ContactUsView extends StatelessWidget {
  const ContactUsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Contact Us")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Card(
              child: ListTile(
                leading: Icon(Icons.location_on, size: 32, color: Colors.blue),
                title: Text("Our Office"),
                subtitle: Text("123 Car Rental Lane, Cityville, Country"),
              ),
            ),
            const SizedBox(height: 10),
            const Card(
              child: ListTile(
                leading: Icon(Icons.email, size: 32, color: Colors.blue),
                title: Text("Email Support"),
                subtitle: Text("support@fluttercarrental.com"),
              ),
            ),
            const SizedBox(height: 10),
            const Card(
              child: ListTile(
                leading: Icon(Icons.phone, size: 32, color: Colors.blue),
                title: Text("Phone"),
                subtitle: Text("+1 (555) 123-4567"),
              ),
            ),
            const SizedBox(height: 20),
            const Text("Business Hours: Mon-Fri, 9AM - 6PM"),
          ],
        ),
      ),
    );
  }
}
