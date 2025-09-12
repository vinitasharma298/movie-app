import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/movie_model.dart';
import '../models/seat_model.dart';
import '../providers/seat_provider.dart';
import '../widgets/seat_widget.dart';
import 'checkout_screen.dart';

class SeatSelectionScreen extends ConsumerWidget {
  final Movie movie;

  const SeatSelectionScreen({super.key, required this.movie});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final seats = ref.watch(seatProvider);
    final seatNotifier = ref.read(seatProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Seats'),
      ),
      body: Column(
        children: [
          const SizedBox(height: 16),
          const Text(
            'Tap to select seats',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 10,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
              ),
              itemCount: seats.length,
              itemBuilder: (context, index) {
                final seat = seats[index];
                return SeatWidget(
                  seat: seat,
                  onTap: () => seatNotifier.toggleSeat(seat.id),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: ElevatedButton(
              onPressed: () {
                final selectedSeats = seatNotifier.selectedSeats;
                if (selectedSeats.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Please select at least one seat')),
                  );
                  return;
                }
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CheckoutScreen(
                      movie: movie,
                      selectedSeats: selectedSeats,
                    ),
                  ),
                );
              },
              child: const Text('Continue to Checkout'),
            ),
          )
        ],
      ),
    );
  }
}
