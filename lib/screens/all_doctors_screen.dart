import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../core/app_styles.dart';

class AllDoctorsScreen extends StatefulWidget {
  final Color? primaryColor;
  final Color? backgroundColor;

  const AllDoctorsScreen({super.key, this.primaryColor, this.backgroundColor});

  @override
  _AllDoctorsScreenState createState() => _AllDoctorsScreenState();
}

class _AllDoctorsScreenState extends State<AllDoctorsScreen> {
  List<Map<String, dynamic>> doctorsList = [
    {
      'name': 'Dr.Pankaj',
      'description':
          'Jorem ipsum dolor, consectetur adipiscing elit. Nunc v libero et',
      'rating': '5.0',
      'image': 'assets/images/dr.pankaj.png',
      'isFavorite': false,
      'cardColor': Color(0xFFDCE5F2),
    },
    {
      'name': 'Dr.Pankaj',
      'description':
          'Jorem ipsum dolor, consectetur adipiscing elit. Nunc v libero et',
      'rating': '5.0',
      'image': 'assets/images/dr.pankaj2.png',
      'isFavorite': true,
      'cardColor': Color(0xFFF3F6FA),
    },
    {
      'name': 'Dr.Pankaj',
      'description':
          'Jorem ipsum dolor, consectetur adipiscing elit. Nunc v libero et',
      'rating': '5.0',
      'image': 'assets/images/dr.pankaj3.png',
      'isFavorite': false,
      'cardColor': Color(0xFFF3F6FA),
    },
    {
      'name': 'Dr.Pankaj',
      'description':
          'Jorem ipsum dolor, consectetur adipiscing elit. Nunc v libero et',
      'rating': '5.0',
      'image': 'assets/images/dr.pankaj.png',
      'isFavorite': false,
      'cardColor': Color(0xFFF3F6FA),
    },
  ];

  @override
  Widget build(BuildContext context) {
    Color mainColor = widget.primaryColor ?? AppColors.e5A88C6;
    Color bgColor = widget.backgroundColor ?? AppColors.white;

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(20, 16, 20, 16),
          child: Column(
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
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
                        'All Doctors',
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
              SizedBox(height: 20),
              Container(
                height: 52,
                decoration: BoxDecoration(
                  color: Color(0xFFF3F4F6),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search a Doctor',
                    hintStyle: TextStyle(
                      fontFamily: AppStyles.fontFamily,
                      fontSize: 15,
                      color: AppColors.grey,
                    ),
                    prefixIcon: Icon(
                      Icons.search,
                      color: AppColors.grey,
                      size: 22,
                    ),
                    suffixIcon: Icon(
                      Icons.mic_none,
                      color: AppColors.grey,
                      size: 22,
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 15),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Expanded(
                child: ListView.separated(
                  itemCount: doctorsList.length,
                  separatorBuilder: (context, index) => SizedBox(height: 16),
                  itemBuilder: (context, index) {
                    Map<String, dynamic> doctor = doctorsList[index];
                    return Container(
                      width: double.infinity,
                      padding: EdgeInsets.fromLTRB(12, 14, 14, 16),
                      decoration: BoxDecoration(
                        color: doctor['cardColor'],
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Image.asset(
                            doctor['image'],
                            width: 138,
                            height: 112,
                            fit: BoxFit.contain,
                          ),
                          SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      doctor['name'],
                                      style: TextStyle(
                                        fontFamily: AppStyles.fontFamily,
                                        fontSize: 17,
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.black,
                                      ),
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          doctorsList[index]['isFavorite'] =
                                              !(doctorsList[index]['isFavorite']
                                                  as bool);
                                        });
                                      },
                                      child: Icon(
                                        doctor['isFavorite']
                                            ? Icons.favorite
                                            : Icons.favorite_border,
                                        color: mainColor,
                                        size: 22,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 8),
                                Text(
                                  doctor['description'],
                                  style: TextStyle(
                                    fontFamily: AppStyles.fontFamily,
                                    fontSize: 12,
                                    height: 1.35,
                                    color: Color(0xFF6B7280),
                                  ),
                                ),
                                SizedBox(height: 14),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    SizedBox(
                                      width: 92,
                                      height: 32,
                                      child: ElevatedButton(
                                        onPressed: () {},
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: mainColor,
                                          foregroundColor: AppColors.white,
                                          elevation: 0,
                                          padding: EdgeInsets.zero,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              18,
                                            ),
                                          ),
                                        ),
                                        child: Text(
                                          'Book',
                                          style: TextStyle(
                                            fontFamily: AppStyles.fontFamily,
                                            fontSize: 13,
                                            fontWeight: FontWeight.w600,
                                            color: AppColors.white,
                                          ),
                                        ),
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.star,
                                          color: Color(0xFFF59E0B),
                                          size: 18,
                                        ),
                                        SizedBox(width: 4),
                                        Text(
                                          doctor['rating'],
                                          style: TextStyle(
                                            fontFamily: AppStyles.fontFamily,
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,
                                            color: AppColors.black,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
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
          ),
        ),
      ),
    );
  }
}
