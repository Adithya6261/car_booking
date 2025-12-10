import 'package:car_booking/screens/controller/car_booking_controller.dart';
import 'package:car_booking/widgets/selection_title.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../widgets/app_button.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/app_card.dart';
import '../../widgets/gap.dart';
import '../booking_confirmation/booking_confirm_screen.dart';


class BookingFormView extends StatefulWidget {
  const BookingFormView({super.key});

  @override
  State<BookingFormView> createState() => _BookingFormViewState();
}

class _BookingFormViewState extends State<BookingFormView> {
  final nameCtrl = TextEditingController();
  final pickupCtrl = TextEditingController();
  final dropoffCtrl = TextEditingController();

  DateTime? pickupDate;
  TimeOfDay? pickupTime;

  DateTime? dropoffDate;
  TimeOfDay? dropoffTime;

  Future<void> _selectDateTime(bool isPickup) async {
    final now = DateTime.now();

    final selectedDate = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now,
      lastDate: DateTime(now.year + 1),
    );

    if (selectedDate == null) return;

    final selectedTime = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 10, minute: 0),
    );

    if (isPickup) {
      pickupDate = selectedDate;
      pickupTime = selectedTime;
    } else {
      dropoffDate = selectedDate;
      dropoffTime = selectedTime;
    }

    setState(() {});
  }

  String formatDate(DateTime? d, TimeOfDay? t) {
    if (d == null || t == null) return "Select date/time";
    return "${d.month}/${d.day}/${d.year} at ${t.format(context)}";
  }

  @override
  Widget build(BuildContext context) {
    final booking = context.watch<BookingController>();
    final car = booking.selectedCar;

    if (car == null) {
      return const Scaffold(
        body: Center(child: Text("No car selected")),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Booking Details")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Car summary card
            AppCard(
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Image.network(
                      car.imageUrl,
                      width: 90,
                      height: 90,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const Gap(14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(car.name, style: Theme.of(context).textTheme.titleLarge),
                        const Gap(4),
                        Text(car.category, style: const TextStyle(color: Color(0xFF6B6B6B), fontSize: 14)),
                      ],
                    ),
                  )
                ],
              ),
            ),

            const Gap(20),

            // Location Section
            const SectionTitle("Location"),
            const Gap(12),

            AppTextField(
              controller: pickupCtrl,
              label: "Pickup Location",
              hint: "Enter pickup location",
              icon: Icons.location_on_outlined,
            ),

            const Gap(16),

            AppTextField(
              controller: dropoffCtrl,
              label: "Dropoff Location",
              hint: "Enter dropoff location",
              icon: Icons.location_on_outlined,
            ),

            const Gap(24),

            // Pickup Time Section
            const SectionTitle("Pickup"),
            const Gap(12),

            AppCard(
              child: InkWell(
                onTap: () => _selectDateTime(true),
                child: Row(
                  children: [
                    const Icon(Icons.calendar_today_outlined, color: Color(0xFF6B6B6B)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        formatDate(pickupDate, pickupTime),
                        style: const TextStyle(
                          fontSize: 15,
                          color: Color(0xFF6B6B6B),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),

            const Gap(24),

            // Dropoff Time Section
            const SectionTitle("Dropoff"),
            const Gap(12),

            AppCard(
              child: InkWell(
                onTap: () => _selectDateTime(false),
                child: Row(
                  children: [
                    const Icon(Icons.calendar_today_outlined, color: Color(0xFF6B6B6B)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        formatDate(dropoffDate, dropoffTime),
                        style: const TextStyle(
                          fontSize: 15,
                          color: Color(0xFF6B6B6B),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),

            const Gap(24),

            // Name
            const SectionTitle("Personal Info"),
            const Gap(12),

            AppTextField(
              controller: nameCtrl,
              label: "Full Name",
              hint: "Enter your name",
              icon: Icons.person_outline,
            ),

            const Gap(30),

            // Confirm Button
            AppButton(
              label: "Confirm Booking",
              onPressed: () {
                booking.updateName(nameCtrl.text);
                booking.updatePickupLocation(pickupCtrl.text);
                booking.updateDropoffLocation(dropoffCtrl.text);

                if (pickupDate != null && pickupTime != null) {
                  booking.setPickupDateTime(pickupDate!, pickupTime!);
                }

                if (dropoffDate != null && dropoffTime != null) {
                  booking.setDropoffDateTime(dropoffDate!, dropoffTime!);
                }

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const BookingConfirmationView(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
