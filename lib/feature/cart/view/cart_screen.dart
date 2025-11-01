import 'package:flutter/material.dart';

import '../../../core/color/color.dart';

class HarvestConnectScreen extends StatelessWidget {
  const HarvestConnectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> products = [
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

    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar: AppBar(
        toolbarHeight: 70,
        scrolledUnderElevation: 0,
        backgroundColor: AppColor.primaryColor,
        elevation: 0,
        leading: Icon(Icons.arrow_back, color: AppColor.backgroundColor),
        title: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              "assets/image/logo512.png",
              height: 30,
              width: 30,
              color: AppColor.backgroundColor,
            ),
            const SizedBox(width: 8),
            Text(
              'HarvestConnect',
              style: TextStyle(
                color: AppColor.backgroundColor,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ],
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: Icon(Icons.more_vert, color: AppColor.backgroundColor),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          GridView.builder(
            itemCount: products.length,
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.8,
              crossAxisSpacing: 5,
              mainAxisSpacing: 5,
            ),
            itemBuilder: (context, index) {
              final product = products[index];
              return Container(
                padding: const EdgeInsets.all(8.0),
                decoration: BoxDecoration(
                  color: AppColor.backgroundColor,
                  borderRadius: BorderRadius.circular(20.0),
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
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Stack(
                      alignment: Alignment.bottomRight,
                      clipBehavior: Clip.none,
                      children: [
                        CircleAvatar(
                          radius: 60,
                          backgroundImage: AssetImage(product['image']!),
                        ),
                        Positioned(
                          right: -5,
                          bottom: -5,
                          child: CircleAvatar(
                            radius: 20,
                            backgroundColor: AppColor.listViewColor,
                            child: CircleAvatar(
                              radius: 15,
                              backgroundImage: AssetImage(
                                product['farmerImage']!,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      product['name']!,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: AppColor.primaryColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      product['price']!,
                      style: TextStyle(fontSize: 14, color: AppColor.textColor),
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 20),

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 20.0,
              vertical: 24.0,
            ),
            decoration: BoxDecoration(
              color: AppColor.backgroundColor,
              borderRadius: BorderRadius.circular(20.0),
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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Shopping Cart',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppColor.primaryColor,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Icon(Icons.add, color: AppColor.textColor, size: 28),
                    const SizedBox(width: 20),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: AppColor.primaryColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '2',
                        style: TextStyle(
                          color: AppColor.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Text(
                      'kg',
                      style: TextStyle(color: AppColor.textColor, fontSize: 18),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                // টাকার হিসাব
                _buildCartInfoRow('Subtotal:', '₹220', '4 piece'),
                const SizedBox(height: 12),
                _buildCartInfoRow('Delivery Fee:', '30', '4 piece'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCartInfoRow(String title, String amount, String quantity) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: TextStyle(fontSize: 16, color: AppColor.textColor)),
        Row(
          children: [
            Text(
              amount,
              style: TextStyle(
                fontSize: 16,
                color: AppColor.primaryColor,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: 30),
            Text(
              quantity,
              style: TextStyle(fontSize: 16, color: AppColor.textColor),
            ),
          ],
        ),
      ],
    );
  }
}
