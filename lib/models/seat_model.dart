class Seat {
  final String id;
  final int row;
  final int column;
  final bool isBooked;
  bool isSelected;

  Seat({
    required this.id,
    required this.row,
    required this.column,
    required this.isBooked,
    this.isSelected = false,
  });
}
