import 'package:flutter/material.dart';
import 'package:hervest_connect/core/color/color.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  bool isPickup = false;
  int selectedPaymentMethod = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Checkout Title
            _buildSectionTitle('Checkout'),
            const SizedBox(height: 16),

            // Horizontally scrolling checkout items
            _buildCheckoutItems(),
            const SizedBox(height: 24),

            // Review Your Order Section
            _buildSectionTitle('Review Your Order'),
            const SizedBox(height: 16),
            _buildReviewOrderCard(),
            const SizedBox(height: 16),
            _buildDeliveryOptionsCard(),
            const SizedBox(height: 24),

            // Payment Method Section
            _buildSectionTitle('Payment Method'),
            const SizedBox(height: 16),
            _buildPaymentMethodCard(),
            const SizedBox(height: 32),

            // Place Order Button
            _buildPlaceOrderButton(),
          ],
        ),
      ),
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

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: AppColor.primaryColor,
      ),
    );
  }

  Widget _buildCheckoutItems() {
    return SizedBox(
      height: 100,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _buildCheckoutItemCard(
            isImageItem: true,
            imagePath: 'assets/img/1 (8).jpg',
            farmerImagePath: 'assets/img/download.jpeg',
            title: 'Organic Tomatoes',
            quantity: '2 kg',
            pieces: '4 piece',
          ),
          const SizedBox(width: 12),
          _buildCheckoutItemCard(
            isImageItem: true,
            imagePath: "assets/img/1 (8).jpg",
            farmerImagePath: 'assets/img/download.jpeg',
            title: 'Sweet Corn',
            quantity: '(10 piece)',
            pieces: '4 piece',
          ),
        ],
      ),
    );
  }

  Widget _buildCheckoutItemCard({
    bool isImageItem = false,
    String? imagePath,
    String? farmerImagePath,
    required String title,
    required String quantity,
    required String pieces,
  }) {
    return Container(
      width: 180,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColor.backgroundColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 5,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          if (isImageItem)
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.bottomRight,
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundImage: AssetImage(imagePath!),
                ),
                Positioned(
                  right: -4,
                  bottom: -4,
                  child: CircleAvatar(
                    radius: 12,
                    backgroundColor: AppColor.listViewColor,
                    child: CircleAvatar(
                      radius: 10,
                      backgroundImage: AssetImage(farmerImagePath!),
                    ),
                  ),
                ),
              ],
            ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: AppColor.textColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  quantity,
                  style: TextStyle(
                    color: AppColor.textColor.withOpacity(0.8),
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  pieces,
                  style: TextStyle(
                    color: AppColor.textColor.withOpacity(0.8),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReviewOrderCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColor.backgroundColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 5,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Radio<bool>(
                      value: true,
                      groupValue: true,
                      onChanged: (val) {},
                      activeColor: AppColor.primaryColor,
                      visualDensity: VisualDensity.compact,
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Pickup from farm',
                            style: TextStyle(
                              color: AppColor.primaryColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            '(Ficla lian foe (Sid))',
                            style: TextStyle(
                              color: AppColor.grey,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Switch(
                      value: isPickup,
                      onChanged: (val) {
                        setState(() => isPickup = val);
                      },
                      activeColor: AppColor.primaryColor,
                      inactiveThumbColor: AppColor.grey,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              'assets/img/Responsive-Google-Map.jpg',
              width: 80,
              height: 80,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDeliveryOptionsCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColor.backgroundColor,
        borderRadius: BorderRadius.circular(16),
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
            'Delivery/Pickup Options',
            style: TextStyle(
              color: AppColor.primaryColor,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            'Ectimaa eer, prodvictoride (E54)',
            style: TextStyle(color: AppColor.grey, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentMethodCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColor.backgroundColor,
        borderRadius: BorderRadius.circular(16),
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
          Row(
            children: [
              Expanded(
                child: _buildPaymentOption(
                  0,
                  Icons.local_shipping,
                  'Cash on Delivery',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildPaymentOption(
                  1,
                  Icons.credit_card,
                  'Credit/Debit Card',
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildPaymentOption(
                  2,
                  Icons.payment,
                  'Credit/Debit Card',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildPaymentOption(
                  3,
                  Icons.account_balance_wallet,
                  'UPI/Mobile Wallet',
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Delivery Fee: 30',
                style: TextStyle(fontSize: 16, color: AppColor.textColor),
              ),
              Text(
                '4 piece',
                style: TextStyle(fontSize: 16, color: AppColor.textColor),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentOption(int index, IconData icon, String label) {
    bool isSelected = selectedPaymentMethod == index;
    return GestureDetector(
      onTap: () {
        setState(() => selectedPaymentMethod = index);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColor.primaryColor.withOpacity(0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? AppColor.primaryColor
                : AppColor.grey.withOpacity(0.3),
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: AppColor.primaryColor, size: 24),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  color: AppColor.textColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlaceOrderButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColor.primaryColor,
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: Text(
          'Place Order',
          style: TextStyle(
            color: AppColor.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
