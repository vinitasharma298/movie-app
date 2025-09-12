import 'package:flutter/material.dart';

class ConfirmationScreen extends StatelessWidget {
  final String bookingId;
  const ConfirmationScreen({super.key, required this.bookingId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Booking Confirmed')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.check_circle_outline, color: Colors.green, size: 80),
              const SizedBox(height: 20),
              Text('Booking ID: $bookingId', style: const TextStyle(fontSize: 20)),
              const SizedBox(height: 10),
              const Text('Enjoy your movie!', style: TextStyle(fontSize: 16)),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
                child: const Text('Go to Home'),
              )
            ],
          ),
        ),
      ),
    );
  }
}
