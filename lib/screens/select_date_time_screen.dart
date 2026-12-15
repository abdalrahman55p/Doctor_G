import 'dart:core';
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../core/app_styles.dart';
import 'appointment_screen.dart';
import 'home_screen.dart';
import 'payment_screen.dart';

class SelectDateTimeScreen extends StatefulWidget {
  final Color? primaryColor;
  final Color? backgroundColor;

  const SelectDateTimeScreen({
    super.key,
    this.primaryColor,
    this.backgroundColor,
  });

  @override
  _SelectDateTimeScreenState createState() => _SelectDateTimeScreenState();
}

class _SelectDateTimeScreenState extends State<SelectDateTimeScreen> {
  int selectedDayIndex = 13;
  int selectedSlotIndex = 1;
  int currentNavIndex = 1;

  List<String> weekDays = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

  final List<Map<String, dynamic>> calendarDays = [
    {'day': '29', 'inMonth': false},
    {'day': '30', 'inMonth': false},
    {'day': '31', 'inMonth': false},
    {'day': '1', 'inMonth': true},
    {'day': '2', 'inMonth': true},
    {'day': '3', 'inMonth': true},
    {'day': '4', 'inMonth': true},
    {'day': '5', 'inMonth': true},
    {'day': '6', 'inMonth': true},
    {'day': '7', 'inMonth': true},
    {'day': '8', 'inMonth': true},
    {'day': '9', 'inMonth': true},
    {'day': '10', 'inMonth': true},
    {'day': '11', 'inMonth': true},
    {'day': '12', 'inMonth': true},
    {'day': '13', 'inMonth': true},
    {'day': '14', 'inMonth': true},
    {'day': '15', 'inMonth': true},
    {'day': '16', 'inMonth': true},
    {'day': '17', 'inMonth': true},
    {'day': '18', 'inMonth': true},
    {'day': '19', 'inMonth': true},
    {'day': '20', 'inMonth': true},
    {'day': '21', 'inMonth': true},
    {'day': '22', 'inMonth': true},
    {'day': '23', 'inMonth': true},
    {'day': '24', 'inMonth': true},
    {'day': '25', 'inMonth': true},
    {'day': '26', 'inMonth': true},
    {'day': '27', 'inMonth': true},
    {'day': '28', 'inMonth': true},
    {'day': '29', 'inMonth': true},
    {'day': '30', 'inMonth': true},
    {'day': '1', 'inMonth': false},
    {'day': '2', 'inMonth': false},
  ];

  List<String> timeSlots = ['10.00 AM', '11.00 AM', '12.00 PM'];

  @override
  Widget build(BuildContext context) {
    Color mainColor = widget.primaryColor ?? AppColors.e5A88C6;
    Color bgColor = widget.backgroundColor ?? AppColors.white;

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(20, 16, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (context) => HomeScreen(
                            primaryColor: mainColor,
                            backgroundColor: bgColor,
                          ),
                        ),
                        (route) => false,
                      );
                    },
                    child: Icon(
                      Icons.arrow_back_ios_new,
                      color: AppColors.black,
                      size: 20,
                    ),
                  ),
                  Expanded(
                    child: Center(
                      child: Text(
                        'Select Date And Time',
                        style: TextStyle(
                          fontFamily: AppStyles.fontFamily,
                          fontSize: 21,
                          fontWeight: FontWeight.bold,
                          color: mainColor,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 20),
                ],
              ),
              SizedBox(height: 24),
              Row(
                children: [
                  Text(
                    'May',
                    style: TextStyle(
                      fontFamily: AppStyles.fontFamily,
                      fontSize: 17,
                      fontWeight: FontWeight.w500,
                      color: AppColors.black,
                    ),
                  ),
                  SizedBox(width: 110),
                  Text(
                    '2023',
                    style: TextStyle(
                      fontFamily: AppStyles.fontFamily,
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      color: mainColor,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(weekDays.length, (index) {
                  return SizedBox(
                    width: 40,
                    child: Center(
                      child: Text(
                        weekDays[index],
                        style: TextStyle(
                          fontFamily: AppStyles.fontFamily,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: AppColors.black,
                        ),
                      ),
                    ),
                  );
                }),
              ),
              SizedBox(height: 10),
              GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: calendarDays.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 7,
                  mainAxisSpacing: 6,
                  crossAxisSpacing: 4,
                  childAspectRatio: 1.05,
                ),
                itemBuilder: (context, index) {
                  Map<String, dynamic> item = calendarDays[index];
                  bool isSelected = selectedDayIndex == index;
                  bool inMonth = item['inMonth'];

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedDayIndex = index;
                      });
                    },
                    child: Center(
                      child: Container(
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(
                          color: isSelected ? mainColor : Colors.transparent,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            item['day'],
                            style: TextStyle(
                              fontFamily: AppStyles.fontFamily,
                              fontSize: 15,
                              fontWeight: isSelected
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                              color: isSelected
                                  ? AppColors.white
                                  : (inMonth
                                        ? AppColors.black
                                        : Color(0xFF9CA3AF)),
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Available Time Slot',
                    style: TextStyle(
                      fontFamily: AppStyles.fontFamily,
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: AppColors.black,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Text(
                      'See All',
                      style: TextStyle(
                        fontFamily: AppStyles.fontFamily,
                        fontSize: 14,
                        color: AppColors.black,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 14),
              Row(
                children: List.generate(timeSlots.length, (index) {
                  bool isSelected = selectedSlotIndex == index;
                  return Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedSlotIndex = index;
                        });
                      },
                      child: Container(
                        height: 50,
                        margin: EdgeInsets.only(
                          right: index < timeSlots.length - 1 ? 10 : 0,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected ? mainColor : Color(0xFFF3F4F6),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Text(
                            timeSlots[index],
                            style: TextStyle(
                              fontFamily: AppStyles.fontFamily,
                              fontSize: 14.5,
                              fontWeight: FontWeight.w500,
                              color: isSelected
                                  ? AppColors.white
                                  : Color(0xFF4B5563),
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
              SizedBox(height: 26),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PaymentScreen(
                          primaryColor: mainColor,
                          backgroundColor: bgColor,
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
                    'Set Appointment',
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
      bottomNavigationBar: Container(
        height: 74,
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        decoration: BoxDecoration(color: AppColors.white),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildNavItem(0, Icons.home_outlined, mainColor),
            _buildNavItem(1, Icons.access_time, mainColor),
            _buildNavItem(2, Icons.chat_bubble_outline, mainColor),
            _buildNavItem(3, Icons.account_circle_outlined, mainColor),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, Color mainColor) {
    bool isSelected = currentNavIndex == index;
    Color bgColor = widget.backgroundColor ?? AppColors.white;
    return GestureDetector(
      onTap: () {
        setState(() {
          currentNavIndex = index;
        });
        if (index == 0) {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (context) => HomeScreen(
                primaryColor: mainColor,
                backgroundColor: bgColor,
              ),
            ),
            (route) => false,
          );
        } else if (index == 3) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AppointmentScreen(
                primaryColor: mainColor,
                backgroundColor: bgColor,
              ),
            ),
          );
        }
      },
      child: Container(
        width: 46,
        height: 46,
        decoration: BoxDecoration(
          color: isSelected ? mainColor : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(
          icon,
          color: isSelected ? AppColors.white : AppColors.black,
          size: 24,
        ),
      ),
    );
  }
}


