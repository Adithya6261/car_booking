import 'package:car_booking/screens/controller/car_booking_controller.dart';
import 'package:car_booking/widgets/selection_title.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_card.dart';
import '../../widgets/icon_label.dart';
import '../../widgets/gap.dart';

class BookingConfirmationView extends StatelessWidget {
  const BookingConfirmationView({super.key});

  String format(DateTime? date, TimeOfDay? time, BuildContext context) {
    if (date == null || time == null) return "Not set";
    return "${date.month}/${date.day}/${date.year} at ${time.format(context)}";
  }

  @override
  Widget build(BuildContext context) {
    final booking = context.watch<BookingController>();
    final car = booking.selectedCar;

    return Scaffold(
      appBar: AppBar(title: const Text("Booking Confirmed")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Gap(20),

           
            // Success icon
            
            Container(
              height: 90,
              width: 90,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                    color: Colors.black.withOpacity(0.07),
                  ),
                ],
              ),
              child: const Icon(Icons.check_circle_outline, size: 50, color: Colors.black),
            ),

            const Gap(20),
            Text("Booking Confirmed", style: Theme.of(context).textTheme.headlineLarge),
            const Text("Your reservation is complete", style: TextStyle(color: Color(0xFF6B6B6B))),
            const Gap(24),

          
            // Reference ID
           
            AppCard(
              child: Column(
                children: [
                  const Text("Booking Reference", style: TextStyle(color: Color(0xFF6B6B6B))),
                  const Gap(8),
                  Text(
                    "RR${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}",
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),

            const Gap(16),

            // Car Summary
            if (car != null)
              AppCard(
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        car.imageUrl,
                        width: 80,
                        height: 80,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const Gap(12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(car.name, style: const TextStyle(fontWeight: FontWeight.w700)),
                          const Gap(4),
                          Text(car.category, style: const TextStyle(color: Color(0xFF6B6B6B))),
                        ],
                      ),
                    )
                  ],
                ),
              ),

            const Gap(16),

            // Booking Details
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionTitle("Details"),
                  const Gap(16),

                  // Pickup Location
                  IconLabel(
                    icon: Icons.location_on_outlined,
                    label: booking.pickupLocation.isEmpty ? "Not set" : booking.pickupLocation,
                  ),
                  const Gap(14),

                  // Pickup Time
                  IconLabel(
                    icon: Icons.calendar_month_outlined,
                    label: format(
                      booking.pickupDate,
                      booking.pickupTime,
                      context,
                    ),
                  ),
                  const Gap(14),

                  // Dropoff Location
                  IconLabel(
                    icon: Icons.location_on_outlined,
                    label: booking.dropoffLocation.isEmpty ? "Not set" : booking.dropoffLocation,
                  ),
                  const Gap(14),

                  // Dropoff Time
                  IconLabel(
                    icon: Icons.calendar_month_outlined,
                    label: format(
                      booking.dropoffDate,
                      booking.dropoffTime,
                      context,
                    ),
                  ),

                  const Gap(16),
                  const Divider(),
                  const Gap(12),

                  // Duration
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Duration", style: TextStyle(color: Color(0xFF6B6B6B))),
                      Text("${booking.rentalDays} days"),
                    ],
                  ),

                  const Gap(12),

                  // Total Price
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Total", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      Text(
                        "\$${booking.totalPrice.toStringAsFixed(0)}",
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const Gap(20),

            // Bottom Buttons
            AppButton(
              label: "Download Receipt",
              isPrimary: false,
              icon: Icons.download_outlined,
              onPressed: () {},
            ),
            const Gap(12),

            AppButton(
              label: "Done",
              onPressed: () {
                booking.reset();
                Navigator.popUntil(context, (route) => route.isFirst);
              },
            ),
          ],
        ),
      ),
    );
  }
}
