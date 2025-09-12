import 'package:flutter_test/flutter_test.dart';
import '../providers/seat_provider.dart';

void main() {
  test('Seat toggle works correctly', () {
    final seatNotifier = SeatNotifier();
    seatNotifier.initializeSeats();

    final seatId = 'A1';
    seatNotifier.toggleSeat(seatId);
    final selected = seatNotifier.state.firstWhere((s) => s.id == seatId);
    expect(selected.isSelected, true);

    seatNotifier.toggleSeat(seatId);
    final deselected = seatNotifier.state.firstWhere((s) => s.id == seatId);
    expect(deselected.isSelected, false);
  });
}
