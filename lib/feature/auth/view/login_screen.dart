import 'package:flutter/material.dart';
import 'package:hervest_connect/core/color/color.dart';
import 'package:hervest_connect/core/shared_widget/custom_navigation.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      body: Padding(
        padding: const EdgeInsets.only(top: 80, left: 20, right: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Align(
              alignment: Alignment.center,
              child: Image.asset(
                "assets/image/Harvest Basket.png",
                height: 150,
                width: 150,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              "HarvestConnect",
              style: TextStyle(
                color: AppColor.primaryColor,
                fontSize: 50,
                fontWeight: FontWeight.bold,
              ),
            ),

            //const SizedBox(height: 10),
            Text(
              "Fresh from our Farms to your Table",
              style: TextStyle(
                color: AppColor.textColor,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 30),
            Image.asset("assets/image/11111111111111.png"),
            const SizedBox(height: 50),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColor.backgroundColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                  side: BorderSide(color: AppColor.primaryColor, width: 2),
                ),
              ),
              onPressed: () {},
              child: Text(
                "Sign up",
                style: TextStyle(
                  color: AppColor.primaryColor,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 50),
                backgroundColor: AppColor.primaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                  side: BorderSide(color: AppColor.backgroundColor, width: 2),
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CustomNavigation()),
                );
              },
              child: Text(
                "Login",
                style: TextStyle(
                  color: AppColor.backgroundColor,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "Browser as Guest",
              style: TextStyle(
                color: AppColor.textColor,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
