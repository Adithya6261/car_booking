// lib/providers/booking_provider.dart
import 'package:car_booking/models/car_model.dart';
import 'package:flutter/material.dart';

class BookingProvider extends ChangeNotifier {
  Car? selectedCar;
  String customerName = '';
  String pickupLocation = '';
  String dropoffLocation = '';
  DateTime? pickupDate;
  TimeOfDay? pickupTime;
  DateTime? dropoffDate;
  TimeOfDay? dropoffTime;

  void selectCar(Car car) {
    selectedCar = car;
    notifyListeners();
  }

  void setCustomerName(String name) {
    customerName = name;
    notifyListeners();
  }

  void setPickupLocation(String location) {
    pickupLocation = location;
    notifyListeners();
  }

  void setDropoffLocation(String location) {
    dropoffLocation = location;
    notifyListeners();
  }

  void setPickupDateTime(DateTime date, TimeOfDay time) {
    pickupDate = date;
    pickupTime = time;
    notifyListeners();
  }

  void setDropoffDateTime(DateTime date, TimeOfDay time) {
    dropoffDate = date;
    dropoffTime = time;
    notifyListeners();
  }

  int getDurationDays() {
    if (pickupDate == null || dropoffDate == null) return 0;
    final d = dropoffDate!.difference(pickupDate!).inDays;
    return d <= 0 ? 1 : d;
  }

  double getTotal() {
    if (selectedCar == null) return 0;
    final days = getDurationDays();
    return selectedCar!.pricePerDay * days;
  }

  void clear() {
    selectedCar = null;
    customerName = '';
    pickupLocation = '';
    dropoffLocation = '';
    pickupDate = null;
    pickupTime = null;
    dropoffDate = null;
    dropoffTime = null;
    notifyListeners();
  }
}
