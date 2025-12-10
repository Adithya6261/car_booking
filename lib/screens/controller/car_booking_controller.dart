import 'package:car_booking/models/car_model.dart';
import 'package:flutter/material.dart';

class BookingController extends ChangeNotifier {
  Car? selectedCar;

  String customerName = "";
  String pickupLocation = "";
  String dropoffLocation = "";

  DateTime? pickupDate;
  TimeOfDay? pickupTime;

  DateTime? dropoffDate;
  TimeOfDay? dropoffTime;

  /// Select car
  void selectCar(Car car) {
    selectedCar = car;
    notifyListeners();
  }

  /// Update user name
  void updateName(String name) {
    customerName = name;
    notifyListeners();
  }

  /// Update pickup location
  void updatePickupLocation(String location) {
    pickupLocation = location;
    notifyListeners();
  }

  /// Update dropoff location
  void updateDropoffLocation(String location) {
    dropoffLocation = location;
    notifyListeners();
  }

  /// Update pickup date/time
  void setPickupDateTime(DateTime date, TimeOfDay time) {
    pickupDate = date;
    pickupTime = time;
    notifyListeners();
  }

  /// Update dropoff date/time
  void setDropoffDateTime(DateTime date, TimeOfDay time) {
    dropoffDate = date;
    dropoffTime = time;
    notifyListeners();
  }

  /// Number of rental days
  int get rentalDays {
    if (pickupDate == null || dropoffDate == null) return 1;
    final diff = dropoffDate!.difference(pickupDate!).inDays;
    return diff <= 0 ? 1 : diff;
  }

  /// Total cost for booking
  double get totalPrice {
    if (selectedCar == null) return 0;
    return selectedCar!.pricePerDay * rentalDays;
  }

  

  /// Reset all booking data
  void reset() {
    selectedCar = null;
    customerName = "";
    pickupLocation = "";
    dropoffLocation = "";
    pickupDate = null;
    dropoffDate = null;
    pickupTime = null;
    dropoffTime = null;
    notifyListeners();
  }
}
