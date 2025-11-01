import 'package:flutter/material.dart';
import 'package:hervest_connect/core/color/color.dart';
import 'package:hervest_connect/feature/details_screen/view/details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Map<String, dynamic>> organicVegetables = [
    {
      'name': 'Organic Tomatoes',
      'price': '₹50/kg',
      'image': 'assets/img/1 (1).jpg',
      'farmerName': 'Rahim Sheikh',
      'farmerImage': 'assets/img/download.jpeg',
    },
    {
      'name': 'Sweet Corn',
      'price': '₹30/piece',
      'image': 'assets/img/1 (2).jpg',
      'farmerName': 'Anil Kumar',
      'farmerImage': 'assets/img/download.jpeg',
    },
    {
      'name': 'Fresh Spinach',
      'price': '₹25/bunch',
      'image': 'assets/img/1 (3).jpg',
      'farmerName': 'Fatima Begum',
      'farmerImage': 'assets/img/download.jpeg',
    },
    {
      'name': 'Organic Carrots',
      'price': '₹40/kg',
      'image': 'assets/img/1 (4).jpg',
      'farmerName': 'Suresh Patel',
      'farmerImage': 'assets/img/download.jpeg',
    },
    {
      'name': 'Bell Peppers',
      'price': '₹80/kg',
      'image': 'assets/img/1 (5).jpg',
      'farmerName': 'Priya Singh',
      'farmerImage': 'assets/img/download.jpeg',
    },
    {
      'name': 'Crisp Cucumbers',
      'price': '₹35/kg',
      'image': 'assets/img/1 (6).jpg',
      'farmerName': 'Imran Khan',
      'farmerImage': 'assets/img/download.jpeg',
    },
    {
      'name': 'Cauliflower',
      'price': '₹45/piece',
      'image': 'assets/img/1 (7).jpg',
      'farmerName': 'Deepa Sharma',
      'farmerImage': 'assets/img/download.jpeg',
    },
    {
      'name': 'Farm Potatoes',
      'price': '₹30/kg',
      'image': 'assets/img/1 (8).jpg',
      'farmerName': 'Vikram Reddy',
      'farmerImage': 'assets/img/download.jpeg',
    },
    {
      'name': 'Green Beans',
      'price': '₹60/kg',
      'image': 'assets/img/1 (1).jpg',
      'farmerName': 'Sunita Devi',
      'farmerImage': 'assets/img/download.jpeg',
    },
    {
      'name': 'Red Onions',
      'price': '₹55/kg',
      'image': 'assets/img/1 (8).jpg',
      'farmerName': 'Arjun Mehta',
      'farmerImage': 'assets/img/download.jpeg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
      children: [
        Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColor.backgroundColor.withOpacity(0.9),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColor.primaryColor.withOpacity(0.5)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.search_rounded, color: AppColor.primaryColor),
                  const SizedBox(width: 10),
                  Text(
                    "Find fresh, local Produce....",
                    style: TextStyle(
                      color: AppColor.primaryColor.withOpacity(0.7),
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Icon(Icons.qr_code_scanner, color: AppColor.primaryColor),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // GridView.builder
        GridView.builder(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.8,
            crossAxisSpacing: 5,
            mainAxisSpacing: 5,
          ),
          itemCount: organicVegetables.length,
          itemBuilder: (context, index) {
            final product = organicVegetables[index];
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailsScreen(
                      image: organicVegetables[index]['image'],
                      farmerName: organicVegetables[index]['farmerName'],
                      price: organicVegetables[index]['price'],
                      farmerImage: organicVegetables[index]['farmerImage'],
                    ),
                  ),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  color: AppColor.backgroundColor,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 1,
                      blurRadius: 5,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        CircleAvatar(
                          radius: 80,
                          backgroundImage: AssetImage(product['image']!),
                        ),
                        Positioned(
                          left: 120.0,
                          top: 110.0,
                          child: CircleAvatar(
                            radius: 25,
                            foregroundColor: AppColor.primaryColor,
                            backgroundImage: AssetImage(
                              product['farmerImage']!,
                            ),
                            child: Icon(
                              Icons.favorite,
                              color: AppColor.backgroundColor,
                              size: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      product['name']!,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColor.primaryColor,
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      product['price']!,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColor.primaryColor,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
