import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/car_model.dart';
import '../../widgets/selection_title.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_card.dart';
import '../../widgets/gap.dart';

import '../../widgets/spec_chips.dart';
import '../booking_form/booking_form_screen.dart';
import '../controller/car_booking_controller.dart';

class CarDetailView extends StatelessWidget {
  final Car car;

  const CarDetailView({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(car.name),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Car Image
            ClipRRect(
              borderRadius: const BorderRadius.vertical(bottom: Radius.circular(20)),
              child: Image.network(
                car.imageUrl,
                width: double.infinity,
                height: 240,
                fit: BoxFit.cover,
              ),
            ),

            const Gap(16),

            // Title + Rating
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  // Car name & category
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(car.name, style: theme.textTheme.titleLarge?.copyWith(fontSize: 22)),
                        const Gap(4),
                        Text(car.category, style: theme.textTheme.bodySmall),
                      ],
                    ),
                  ),

                  // Rating
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: const Color(0xFFE0E0E0)),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.star, size: 18, color: Colors.black),
                        const SizedBox(width: 6),
                        Text(car.rating.toString(), style: const TextStyle(fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const Gap(16),

            // Spec Chips
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  SpecChip(icon: Icons.event_seat, label: '${car.seats} Seats'),
                  const SizedBox(width: 12),
                  SpecChip(icon: Icons.settings, label: car.transmission),
                  const SizedBox(width: 12),
                  SpecChip(icon: Icons.local_gas_station, label: car.fuel),
                ],
              ),
            ),

            const Gap(20),

            // ABOUT SECTION
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionTitle("About"),
                    const Gap(8),
                    Text(
                      "Experience comfort and performance with the ${car.name}. "
                      "Perfect for city driving and long trips. Equipped with premium safety "
                      "features and modern technology.",
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ),

            // FEATURES SECTION
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionTitle("Features"),
                    const Gap(12),
                    Wrap(
                      spacing: 12,
                      runSpacing: 10,
                      children: car.features
                          .map(
                            (f) => Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.circle, size: 6, color: Color(0xFF6B6B6B)),
                                const SizedBox(width: 8),
                                Text(
                                  f,
                                  style: const TextStyle(color: Color(0xFF6B6B6B)),
                                ),
                              ],
                            ),
                          )
                          .toList(),
                    ),
                  ],
                ),
              ),
            ),

            const Gap(20),

            // PRICE & BOOK NOW BUTTON
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  // Price
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Price per day", style: TextStyle(color: Color(0xFF6B6B6B), fontSize: 14)),
                        const Gap(6),
                        Text(
                          "\$${car.pricePerDay.toStringAsFixed(0)}",
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Book Button
                  SizedBox(
                    width: 150,
                    child: AppButton(
                      label: "Book Now",
                      onPressed: () {
                        context.read<BookingController>().selectCar(car);

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const BookingFormView(),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            const Gap(30),
          ],
        ),
      ),
    );
  }
}
