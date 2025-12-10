import 'package:flutter/material.dart';
import '../../core/responsive/responsive_layout.dart';
import '../../data/cars_data.dart';
import '../../widgets/car_card_widget.dart';
import '../../widgets/gap.dart';
import '../car_details/cars_details_screen.dart';

class CarListView extends StatefulWidget {
  const CarListView({super.key});

  @override
  State<CarListView> createState() => _CarListViewState();
}

class _CarListViewState extends State<CarListView> {
  final TextEditingController searchCtrl = TextEditingController();
  final List<String> categories = ["All", "SUV", "Sedan", "Electric", "Sports"];

  String selectedCategory = "All";

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobile: buildMobile(context),
      tablet: buildGrid(context, columns: 2),
      desktop: buildGrid(context, columns: 3),
    );
  }

  // -----------------------------
  // MOBILE LAYOUT (List)
  // -----------------------------
  Widget buildMobile(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Available Cars"),
      ),
      body: Column(
        children: [
          const Gap(12),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child:
                // Search Field
                TextField(
                  controller: searchCtrl,
                  decoration: InputDecoration(
                    hintText: "Search",
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onChanged: (_) => setState(() {}),
                ),
          ),

          const Gap(12),

          // Category Chips
          SizedBox(
            height: 48,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemBuilder: (_, index) {
                String cat = categories[index];
                bool isSelected = selectedCategory == cat;

                return GestureDetector(
                  onTap: () => setState(() => selectedCategory = cat),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.black : Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: const Color(0xFFE0E0E0)),
                    ),
                    child: Text(
                      cat,
                      style: TextStyle(
                        color: isSelected ? Colors.white : Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                );
              },
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemCount: categories.length,
            ),
          ),

          const Gap(12),

          // Car List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              itemCount: filteredCars.length,
              itemBuilder: (_, index) {
                final car = filteredCars[index];
                return CarCard(
                  car: car,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CarDetailView(car: car),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget buildGrid(BuildContext context, {required int columns}) {
    return Scaffold(
      appBar: AppBar(title: const Text("Available Cars")),
      body: Column(
        children: [
          const Gap(12),

          // Search Bar Row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              children: [
                // Search Field
                Expanded(
                  child: TextField(
                    controller: searchCtrl,
                    decoration: InputDecoration(
                      hintText: "Search cars...",
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                ),
                const SizedBox(width: 16),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.filter_alt_outlined, color: Colors.white),
                    onPressed: () {},
                  ),
                ),
              ],
            ),
          ),

          const Gap(12),

          // Grid of Cars
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(24),
              itemCount: filteredCars.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.76,
              ),
              itemBuilder: (_, index) {
                final car = filteredCars[index];
                return CarCard(
                  car: car,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CarDetailView(car: car),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // FILTER LOGIC
  List<dynamic> get filteredCars {
    return mockCars.where((car) {
      final q = searchCtrl.text.toLowerCase();

      final matchesSearch = q.isEmpty || car.name.toLowerCase().contains(q) || car.category.toLowerCase().contains(q);

      final matchesCategory = selectedCategory == "All" || car.category.toLowerCase() == selectedCategory.toLowerCase();

      return matchesSearch && matchesCategory;
    }).toList();
  }
}
