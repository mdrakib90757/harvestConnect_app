import 'package:flutter/material.dart';
import 'package:hervest_connect/core/color/color.dart';

class FarmerProfileScreen extends StatelessWidget {
  const FarmerProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar: _buildAppBar(),
      body: _buildBody(),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      toolbarHeight: 70,
      scrolledUnderElevation: 0,
      backgroundColor: AppColor.primaryColor,
      elevation: 0,
      leading: Icon(Icons.arrow_back, color: AppColor.white),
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
              color: AppColor.white,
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
          child: Icon(Icons.more_vert, color: AppColor.white),
        ),
      ],
    );
  }

  Widget _buildBody() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: Farmer Avatar and Message Button
          _buildHeader(),
          const SizedBox(height: 24),

          // Farm Details
          _buildFarmDetails(),
          const SizedBox(height: 16),

          // Reviews
          _buildReviews(),
          const SizedBox(height: 16),

          // Map Image
          _buildMapImage(),
          const SizedBox(height: 24),

          // Available Produce Section
          _buildAvailableProduce(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const CircleAvatar(
          radius: 40,
          backgroundImage: AssetImage('assets/img/download.jpeg'),
        ),
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColor.primaryColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          ),
          child: Text(
            'Message Farmer',
            style: TextStyle(
              color: AppColor.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFarmDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Sunil's Farm",
          style: TextStyle(
            color: AppColor.primaryColor,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          "Hello! Our family has been cultivating organic produce for generations...",
          style: TextStyle(
            color: AppColor.textColor,
            fontSize: 16,
            height: 1.4,
          ),
        ),
      ],
    );
  }

  Widget _buildReviews() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Customer story:',
          style: TextStyle(color: AppColor.textColor, fontSize: 16),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Icon(Icons.star, color: Colors.amber, size: 20),
            Icon(Icons.star, color: Colors.amber, size: 20),
            Icon(Icons.star, color: Colors.amber, size: 20),
            Icon(Icons.star, color: Colors.amber, size: 20),
            Icon(Icons.star_half, color: Colors.amber, size: 20),
            const SizedBox(width: 8),
            Text(
              '1 reviews',
              style: TextStyle(color: AppColor.textColor, fontSize: 14),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMapImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Image.asset(
        'assets/img/Responsive-Google-Map.jpg',
        width: double.infinity,
        height: 150,
        fit: BoxFit.cover,
      ),
    );
  }

  Widget _buildAvailableProduce() {
    final List<Map<String, String>> produceItems = [
      {
        'name': 'Organic Tomatoes',
        'price': '₹50/kg',
        'image': 'assets/img/1 (4).jpg',
        'farmerImage': 'assets/img/download.jpeg',
      },
      {
        'name': 'Sweet Corn',
        'price': '₹30/pkg',
        'image': 'assets/img/1 (4).jpg',
        'farmerImage': 'assets/img/download.jpeg',
      },
      {
        'name': 'Sweet Corn',
        'price': '₹30/pkg',
        'image': 'assets/img/1 (4).jpg',
        'farmerImage': 'assets/img/download.jpeg',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Available Produce',
          style: TextStyle(
            color: AppColor.primaryColor,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 180,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: produceItems.length,
            itemBuilder: (context, index) {
              final item = produceItems[index];
              return Container(
                width: 150,
                margin: const EdgeInsets.only(right: 12),
                decoration: BoxDecoration(
                  color: AppColor.backgroundColor,
                  borderRadius: BorderRadius.circular(20),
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
                  children: [
                    if (index == 0)
                      Expanded(
                        child: ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(20),
                          ),
                          child: Image.asset(
                            item['image']!,
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        ),
                      )
                    else
                      Expanded(
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            CircleAvatar(
                              radius: 50,
                              backgroundImage: AssetImage(item['image']!),
                            ),
                            Positioned(
                              bottom: 0,
                              right: 15,
                              child: CircleAvatar(
                                radius: 15,
                                backgroundColor: AppColor.listViewColor,
                                child: CircleAvatar(
                                  radius: 13,
                                  backgroundImage: AssetImage(
                                    item['farmerImage']!,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                        children: [
                          Text(
                            item['name']!,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppColor.primaryColor,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            item['price']!,
                            style: TextStyle(
                              color: AppColor.textColor,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
