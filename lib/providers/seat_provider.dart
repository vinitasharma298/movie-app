import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/seat_model.dart';

class SeatNotifier extends StateNotifier<List<Seat>> {
  SeatNotifier() : super([]);

  void initializeSeats() {
    List<Seat> newSeats = [];
    for (int row = 0; row < 8; row++) {
      for (int col = 0; col < 10; col++) {
        newSeats.add(Seat(
          id: '${String.fromCharCode(65 + row)}$col',
          row: row,
          column: col,
          isBooked: (row == 1 && col % 3 == 0), // mock booked seats
        ));
      }
    }
    state = newSeats;
  }

  void toggleSeat(String seatId) {
    state = state.map((seat) {
      if (seat.id == seatId && !seat.isBooked) {
        return Seat(
          id: seat.id,
          row: seat.row,
          column: seat.column,
          isBooked: seat.isBooked,
          isSelected: !seat.isSelected,
        );
      }
      return seat;
    }).toList();
  }

  List<Seat> get selectedSeats => state.where((seat) => seat.isSelected).toList();
}

final seatProvider = StateNotifierProvider<SeatNotifier, List<Seat>>((ref) {
  final seatNotifier = SeatNotifier();
  seatNotifier.initializeSeats();
  return seatNotifier;
});
