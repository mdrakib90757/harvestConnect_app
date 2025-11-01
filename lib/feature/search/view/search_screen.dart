import 'package:flutter/material.dart';
import 'package:hervest_connect/core/color/color.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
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
      body: Center(child: Text("Search_screen")),
    );
  }
}
