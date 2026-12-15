

import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../core/app_styles.dart';
import 'payment_success_screen.dart';

class PaymentScreen extends StatefulWidget {
  final Color? primaryColor;
  final Color? backgroundColor;
  final String? amount;
  final String? defaultHolderName;

  const PaymentScreen({super.key, 
    this.primaryColor,
    this.backgroundColor,
    this.amount,
    this.defaultHolderName,
  });

  @override
  _PaymentScreenState createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  bool isCardPayment = true;
  late TextEditingController cardNumberController;
  late TextEditingController expiryDateController;
  late TextEditingController cvvController;
  late TextEditingController holderNameController;

  @override
  void initState() {
    super.initState();
    cardNumberController = TextEditingController(text: '1234 8896 1145 0896');
    expiryDateController = TextEditingController(text: '10/02/2022');
    cvvController = TextEditingController(text: '204');
    holderNameController = TextEditingController(
      text: widget.defaultHolderName ?? 'Pankaj Sharma',
    );
  }

  @override
  void dispose() {
    cardNumberController.dispose();
    expiryDateController.dispose();
    cvvController.dispose();
    holderNameController.dispose();
    super.dispose();
  }

  Widget _buildInputField({
    required String label,
    required TextEditingController controller,
    TextInputType? keyboardType,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontFamily: AppStyles.fontFamily,
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: AppColors.black,
          ),
        ),
        SizedBox(height: 8),
        Container(
          height: 52,
          decoration: BoxDecoration(
            color: Color(0xFFF3F4F6),
            borderRadius: BorderRadius.circular(10),
          ),
          child: TextField(
            controller: controller,
            keyboardType: keyboardType ?? TextInputType.text,
            style: TextStyle(
              fontFamily: AppStyles.fontFamily,
              fontSize: 14.5,
              color: Color(0xFF4B5563),
            ),
            decoration: InputDecoration(
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 15,
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    Color mainColor = widget.primaryColor ?? AppColors.e5A88C6;
    Color sheetBg = widget.backgroundColor ?? AppColors.white;
    String displayAmount = widget.amount ?? '\$120.00';

    return Scaffold(
      backgroundColor: mainColor,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(20, 14, 20, 28),
              child: Column(
                children: [
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.arrow_back_ios_new,
                            color: AppColors.black,
                            size: 18,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Center(
                          child: Text(
                            'Payment',
                            style: TextStyle(
                              fontFamily: AppStyles.fontFamily,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: AppColors.white,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 44),
                    ],
                  ),
                  SizedBox(height: 28),
                  Text(
                    displayAmount,
                    style: TextStyle(
                      fontFamily: AppStyles.fontFamily,
                      fontSize: 38,
                      fontWeight: FontWeight.bold,
                      color: AppColors.white,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: sheetBg,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(32),
                    topRight: Radius.circular(32),
                  ),
                ),
                child: SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(20, 26, 20, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Doctor Chanalding Payment Method',
                        style: TextStyle(
                          fontFamily: AppStyles.fontFamily,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.black,
                        ),
                      ),
                      SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(
                            child: SizedBox(
                              height: 48,
                              child: ElevatedButton(
                                onPressed: () {
                                  setState(() {
                                    isCardPayment = true;
                                  });
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: isCardPayment
                                      ? mainColor
                                      : Color(0xFFF3F4F6),
                                  foregroundColor: isCardPayment
                                      ? AppColors.white
                                      : Color(0xFF374151),
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child: Text(
                                  'Card Payment',
                                  style: TextStyle(
                                    fontFamily: AppStyles.fontFamily,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: isCardPayment
                                        ? AppColors.white
                                        : Color(0xFF374151),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 14),
                          Expanded(
                            child: SizedBox(
                              height: 48,
                              child: ElevatedButton(
                                onPressed: () {
                                  setState(() {
                                    isCardPayment = false;
                                  });
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: !isCardPayment
                                      ? mainColor
                                      : Color(0xFFF3F4F6),
                                  foregroundColor: !isCardPayment
                                      ? AppColors.white
                                      : Color(0xFF374151),
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child: Text(
                                  'Cash Payment',
                                  style: TextStyle(
                                    fontFamily: AppStyles.fontFamily,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: !isCardPayment
                                        ? AppColors.white
                                        : Color(0xFF374151),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 22),
                      _buildInputField(
                        label: 'Card Number',
                        controller: cardNumberController,
                        keyboardType: TextInputType.number,
                      ),
                      SizedBox(height: 18),
                      Row(
                        children: [
                          Expanded(
                            child: _buildInputField(
                              label: 'Expiry Date',
                              controller: expiryDateController,
                              keyboardType: TextInputType.datetime,
                            ),
                          ),
                          SizedBox(width: 14),
                          Expanded(
                            child: _buildInputField(
                              label: 'CVV',
                              controller: cvvController,
                              keyboardType: TextInputType.number,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 18),
                      _buildInputField(
                        label: 'Name',
                        controller: holderNameController,
                        keyboardType: TextInputType.name,
                      ),
                      SizedBox(height: 28),
                      SizedBox(
                        width: double.infinity,
                        height: 54,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => PaymentSuccessScreen(
                                  primaryColor: mainColor,
                                  backgroundColor: sheetBg,
                                ),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: mainColor,
                            foregroundColor: AppColors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: Text(
                            'Pay Now',
                            style: TextStyle(
                              fontFamily: AppStyles.fontFamily,
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: AppColors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


