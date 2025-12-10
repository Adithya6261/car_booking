import 'package:car_booking/screens/controller/car_booking_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => BookingController()),
      ],
      child: const CarRentalApp(),
    ),
  );
}
