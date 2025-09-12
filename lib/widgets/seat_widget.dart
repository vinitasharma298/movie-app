import 'package:flutter/material.dart';
import '../models/seat_model.dart';

class SeatWidget extends StatelessWidget {
  final Seat seat;
  final VoidCallback onTap;

  const SeatWidget({super.key, required this.seat, required this.onTap});

  @override
  Widget build(BuildContext context) {
    Color color;

    if (seat.isBooked) {
      color = Colors.grey;
    } else if (seat.isSelected) {
      color = Colors.green;
    } else {
      color = Colors.white;
    }

    return GestureDetector(
      onTap: seat.isBooked ? null : onTap,
      child: Container(
        decoration: BoxDecoration(
          color: color,
          border: Border.all(color: Colors.black),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Center(child: Text(seat.id, style: const TextStyle(fontSize: 12,fontWeight: FontWeight.w300,color: Colors.black))),
      ),
    );
  }
}
