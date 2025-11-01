import 'package:flutter/material.dart';
import 'package:hervest_connect/core/color/color.dart';

import 'home_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final List<Map<String, dynamic>> categories = [
    {'icon': Icons.grass_rounded, 'label': 'Vegetables'},
    {'icon': Icons.apple_rounded, 'label': 'Fruits'},
    {'icon': Icons.egg_alt_outlined, 'label': 'Dairy & Eggs'},
    {'icon': Icons.blender_outlined, 'label': 'Dairy & Eggs'},
    {'icon': Icons.hive_outlined, 'label': 'Honey Burns'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        toolbarHeight: 70,
        backgroundColor: AppColor.primaryColor,
        leading: IconButton(
          onPressed: () {},
          icon: Icon(
            Icons.arrow_back,
            color: AppColor.backgroundColor,
            size: 25,
          ),
        ),
        title: Column(
          children: [
            Image.asset(
              "assets/image/logo512.png",
              height: 30,
              width: 30,
              color: AppColor.backgroundColor,
            ),
            Text(
              "HarvestConnect",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: AppColor.backgroundColor,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.more_vert,
              color: AppColor.backgroundColor,
              size: 25,
            ),
          ),
        ],
        centerTitle: true,
      ),
      body: Stack(
        children: [
          const HomeScreen(),

          // DraggableScrollableSheet
          DraggableScrollableSheet(
            initialChildSize: 0.5,
            minChildSize: 0.15,
            maxChildSize: 0.8,
            builder: (BuildContext context, ScrollController scrollController) {
              return Container(
                decoration: BoxDecoration(
                  color: AppColor.backgroundColor,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.5),
                      spreadRadius: 5,
                      blurRadius: 7,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: ListView(
                  controller: scrollController,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Center(
                            child: Container(
                              width: 40,
                              height: 5,
                              decoration: BoxDecoration(
                                color: AppColor.primaryColor,
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.all(16.0),
                          child: Text(
                            'Categories',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: AppColor.primaryColor,
                            ),
                          ),
                        ),

                        // Categories ListView
                        SizedBox(
                          height: 100,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: categories.length,
                            itemBuilder: (context, index) {
                              final category = categories[index];
                              return Container(
                                width: 100,
                                padding: EdgeInsets.all(5),
                                margin: EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: AppColor.backgroundColor,
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: AppColor.primaryColor.withOpacity(
                                      0.5,
                                    ),
                                    width: 2,
                                  ),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                  ),
                                  child: Column(
                                    children: [
                                      Icon(category['icon'], size: 30),
                                      Text(
                                        category['label'],
                                        style: TextStyle(
                                          color: AppColor.textColor,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 10),

                        // Farmers Near You
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Text(
                            "Farmers Near You",
                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                              color: AppColor.primaryColor,
                            ),
                          ),
                        ),
                        // const SizedBox(height: 10),
                        // Farmers ListView
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              margin: EdgeInsets.all(10),
                              child: Card(
                                color: AppColor.backgroundColor,
                                elevation: 5,
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    children: [
                                      CircleAvatar(
                                        radius: 50,
                                        backgroundImage: AssetImage(
                                          "assets/img/download (1).jpeg",
                                        ),
                                      ),
                                      SizedBox(height: 15),
                                      Text(
                                        "Sunil Farms",
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: AppColor.primaryColor,
                                          fontSize: 20,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),

                            // Farmers ListView
                            Column(
                              children: [
                                Container(
                                  margin: EdgeInsets.all(10),
                                  child: Card(
                                    color: AppColor.backgroundColor,
                                    elevation: 5,
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Row(
                                        children: [
                                          CircleAvatar(
                                            radius: 20,
                                            backgroundImage: AssetImage(
                                              "assets/img/download (1).jpeg",
                                            ),
                                          ),
                                          SizedBox(width: 15),
                                          Text(
                                            "Rurrts Barm",
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color: AppColor.primaryColor,
                                              fontSize: 20,
                                            ),
                                          ),
                                          SizedBox(width: 10),
                                          Icon(
                                            Icons.circle_outlined,
                                            color: AppColor.primaryColor,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                Container(),
                                Container(
                                  margin: EdgeInsets.all(20),
                                  child: Card(
                                    color: AppColor.backgroundColor,
                                    elevation: 5,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 10,
                                      ),
                                      child: Text(
                                        "Priya`s Harvest",
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: AppColor.primaryColor,
                                          fontSize: 30,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
