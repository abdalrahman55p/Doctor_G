import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../core/app_styles.dart';
import 'home_screen.dart';
import 'select_date_time_screen.dart';

class AppointmentScreen extends StatefulWidget {
  final Color? primaryColor;
  final Color? backgroundColor;
  final String? doctorName;
  final String? specialty;
  final String? price;
  final String? imagePath;

  const AppointmentScreen({
    super.key,
    this.primaryColor,
    this.backgroundColor,
    this.doctorName,
    this.specialty,
    this.price,
    this.imagePath,
  });

  @override
  _AppointmentScreenState createState() => _AppointmentScreenState();
}

class _AppointmentScreenState extends State<AppointmentScreen> {
  int selectedHourIndex = 1;
  int selectedDateIndex = 0;

  List<String> workingHours = [
    '10.00 AM',
    '11.00 AM',
    '12.00 PM',
  ];

  List<String> datesList = [
    'Sun 4',
    'Mon 5',
    'Tue 6',
  ];

  @override
  Widget build(BuildContext context) {
    Color mainColor = widget.primaryColor ?? AppColors.e5A88C6;
    Color bgColor = widget.backgroundColor ?? AppColors.white;
    String name = widget.doctorName ?? 'Dr.Pankaj';
    String spec = widget.specialty ?? 'Denteeth';
    String fee = widget.price ?? '\$120.00';
    String img = widget.imagePath ?? "assets/images/profile.jpg";

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(20, 16, 20, 24),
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
                        'Appointment',
                        style: TextStyle(
                          fontFamily: AppStyles.fontFamily,
                          fontSize: 22,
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 112,
                    height: 118,
                    decoration: BoxDecoration(
                      color: Color(0xFFE5E7EB),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Image.asset(
                        img,
                        width: 112,
                        height: 118,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  SizedBox(width: 18),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              name,
                              style: TextStyle(
                                fontFamily: AppStyles.fontFamily,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: AppColors.black,
                              ),
                            ),
                            Row(
                              children: [
                                Container(
                                  width: 34,
                                  height: 34,
                                  decoration: BoxDecoration(
                                    color: Color(0xFFEAF1FA),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.chat_bubble_outline,
                                    color: mainColor,
                                    size: 16,
                                  ),
                                ),
                                SizedBox(width: 8),
                                Container(
                                  width: 34,
                                  height: 34,
                                  decoration: BoxDecoration(
                                    color: Color(0xFFEAF1FA),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.phone_outlined,
                                    color: mainColor,
                                    size: 16,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: 6),
                        Text(
                          spec,
                          style: TextStyle(
                            fontFamily: AppStyles.fontFamily,
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: mainColor,
                          ),
                        ),
                        SizedBox(height: 22),
                        Text(
                          fee,
                          style: TextStyle(
                            fontFamily: AppStyles.fontFamily,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: mainColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24),
              Text(
                'Details',
                style: TextStyle(
                  fontFamily: AppStyles.fontFamily,
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: AppColors.black,
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Worem ipsum dolor sit amet, consectetur adipiscing elit. Nunc vulputate libero et velit interdum, ac aliquet odio mattis. Class aptent taciti sociosqu ad litora torquent per conubia nostra, per inceptos himenaeos. Curabitur tempus urna at turpis condimentum lobortis. Ut commodo',
                style: TextStyle(
                  fontFamily: AppStyles.fontFamily,
                  fontSize: 13.5,
                  height: 1.45,
                  color: Color(0xFF9CA3AF),
                ),
              ),
              SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Working Hours',
                    style: TextStyle(
                      fontFamily: AppStyles.fontFamily,
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: AppColors.black,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SelectDateTimeScreen(
                            primaryColor: mainColor,
                            backgroundColor: bgColor,
                          ),
                        ),
                      );
                    },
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
                children: List.generate(workingHours.length, (index) {
                  bool isSelected = selectedHourIndex == index;
                  return Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedHourIndex = index;
                        });
                      },
                      child: Container(
                        height: 52,
                        margin: EdgeInsets.only(
                          right: index < workingHours.length - 1 ? 10 : 0,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected ? mainColor : Color(0xFFF3F4F6),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Text(
                            workingHours[index],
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
              SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Date',
                    style: TextStyle(
                      fontFamily: AppStyles.fontFamily,
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: AppColors.black,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SelectDateTimeScreen(
                            primaryColor: mainColor,
                            backgroundColor: bgColor,
                          ),
                        ),
                      );
                    },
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
                children: List.generate(datesList.length, (index) {
                  bool isSelected = selectedDateIndex == index;
                  return Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedDateIndex = index;
                        });
                      },
                      child: Container(
                        height: 52,
                        margin: EdgeInsets.only(
                          right: index < datesList.length - 1 ? 10 : 0,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected ? mainColor : Color(0xFFF3F4F6),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Text(
                            datesList[index],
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
              SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SelectDateTimeScreen(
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
                    'Book an Appointment',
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
    );
  }
}