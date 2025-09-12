import 'package:flutter/material.dart';
import '../models/movie_model.dart';
import '../models/seat_model.dart';
import 'confirmation_screen.dart';

class CheckoutScreen extends StatelessWidget {
  final Movie movie;
  final List<Seat> selectedSeats;

  const CheckoutScreen({super.key, required this.movie, required this.selectedSeats});

  @override
  Widget build(BuildContext context) {
    final total = selectedSeats.length * 100;

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Movie: ${movie.title}', style: const TextStyle(fontSize: 18)),
            Text('Seats: ${selectedSeats.map((e) => e.id).join(', ')}'),
            Text('Total: ₹$total'),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  final bookingId = DateTime.now().millisecondsSinceEpoch.toString();
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ConfirmationScreen(bookingId: bookingId),
                    ),
                  );
                },
                child: const Text('Pay Now'),
              ),
            )
          ],
        ),
      ),
    );
  }
}
