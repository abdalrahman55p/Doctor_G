import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../core/app_styles.dart';
import '../widgets/category_chip.dart';
import '../widgets/nav_item.dart';
import 'all_doctors_screen.dart';
import 'appointment_screen.dart';
import 'select_date_time_screen.dart';

class HomeScreen extends StatefulWidget {
  final Color? primaryColor;
  final Color? backgroundColor;
  final String? userName;
  final String? userImage;
  final int? notificationCount;
  final String? bannerTitle;
  final String? bannerDescription;
  final String? bannerImage;
  final List<String>? categories;
  final String? featuredDoctorName;
  final String? featuredDoctorDescription;
  final String? featuredDoctorImage;
  final String? featuredDoctorRating;
  final String? featuredDoctorSpecialty;
  final String? featuredDoctorPrice;

  const HomeScreen({
    super.key,
    this.primaryColor,
    this.backgroundColor,
    this.userName,
    this.userImage,
    this.notificationCount,
    this.bannerTitle,
    this.bannerDescription,
    this.bannerImage,
    this.categories,
    this.featuredDoctorName,
    this.featuredDoctorDescription,
    this.featuredDoctorImage,
    this.featuredDoctorRating,
    this.featuredDoctorSpecialty,
    this.featuredDoctorPrice,
  });

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;
  int currentBannerIndex = 1;
  bool isDoctorFavorite = false;

  PreferredSizeWidget _buildUnifiedAppBar(
    Color mainColor,
    Color bgColor,
    String nameText,
    String avatarPath,
    int notifCount,
  ) {
    return AppBar(
      backgroundColor: bgColor,
      elevation: 0,
      automaticallyImplyLeading: false,
      titleSpacing: 20,
      title: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.background,
            ),
            child: ClipOval(
              child: Image.asset(
                avatarPath,
                width: 52,
                height: 52,
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hi,Welcome Back,',
                style: TextStyle(
                  fontFamily: AppStyles.fontFamily,
                  fontSize: 13,
                  color: AppColors.grey,
                ),
              ),
              SizedBox(height: 2),
              Text(
                nameText,
                style: TextStyle(
                  fontFamily: AppStyles.fontFamily,
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: AppColors.black,
                ),
              ),
            ],
          ),
        ],
      ),
      actions: [
        Padding(
          padding: EdgeInsets.only(right: 20),
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              Icon(
                Icons.notifications_none,
                color: AppColors.black,
                size: 28,
              ),
              if (notifCount > 0)
                Positioned(
                  right: 3,
                  top: 12,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    Color mainColor = widget.primaryColor ?? AppColors.e5A88C6;
    Color bgColor = widget.backgroundColor ?? AppColors.white;
    String nameText = widget.userName ?? 'Pankaj Sharma';
    String avatarPath = widget.userImage ?? "assets/images/profile.jpg";
    int notifCount = widget.notificationCount ?? 1;
    String centerTitle = widget.bannerTitle ?? 'Medical Center';
    String centerDesc = widget.bannerDescription ??
        'Lorem ipsum dolor, consectetur adipiscing elit. Nunc v libero et';
    String centerImg = widget.bannerImage ?? "assets/images/medical.png";
    List<String> categoryItems = widget.categories ??
        [
          'Denteeth',
          'Theripist',
          'Surgeon',
        ];
    String docName = widget.featuredDoctorName ?? 'Dr.Pankaj';
    String docDesc = widget.featuredDoctorDescription ??
        'Jorem ipsum dolor, consectetur adipiscing elit. Nunc v libero et';
    String docImg = widget.featuredDoctorImage ?? "assets/images/dr.pankaj.png";
    String docRating = widget.featuredDoctorRating ?? '5.0';
    String docSpec = widget.featuredDoctorSpecialty ?? 'Denteeth';
    String docPrice = widget.featuredDoctorPrice ?? '\$120.00';

    return Scaffold(
      backgroundColor: bgColor,
      appBar: _buildUnifiedAppBar(
        mainColor,
        bgColor,
        nameText,
        avatarPath,
        notifCount,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(20, 12, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 52,
                decoration: BoxDecoration(
                  color: AppColors.surfaceAlt,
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
              Container(
                width: double.infinity,
                height: 162,
                decoration: BoxDecoration(
                  color: mainColor,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    Expanded(
                      flex: 6,
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(18, 22, 8, 18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              centerTitle,
                              style: TextStyle(
                                fontFamily: AppStyles.fontFamily,
                                fontSize: 21,
                                fontWeight: FontWeight.bold,
                                color: AppColors.white,
                              ),
                            ),
                            SizedBox(height: 10),
                            Text(
                              centerDesc,
                              style: TextStyle(
                                fontFamily: AppStyles.fontFamily,
                                fontSize: 12.5,
                                height: 1.4,
                                color: AppColors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 5,
                      child: Align(
                        alignment: Alignment.bottomRight,
                        child: Image.asset(
                          centerImg,
                          width: 230,
                          height: 154,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(4, (index) {
                  bool isActive = index == currentBannerIndex;
                  return Container(
                    margin: EdgeInsets.symmetric(horizontal: 4),
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isActive ? mainColor : AppColors.iconInactive,
                    ),
                  );
                }),
              ),
              SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Categories',
                    style: TextStyle(
                      fontFamily: AppStyles.fontFamily,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.black,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AppointmentScreen(
                            primaryColor: mainColor,
                            backgroundColor: bgColor,
                            doctorName: docName,
                            specialty: docSpec,
                            price: docPrice,
                            imagePath: avatarPath,
                          ),
                        ),
                      );
                    },
                    child: Text(
                      'See All',
                      style: TextStyle(
                        fontFamily: AppStyles.fontFamily,
                        fontSize: 14,
                        color: AppColors.grey,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 14),
              SizedBox(
                height: 68,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: categoryItems.length,
                  separatorBuilder: (context, index) => SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    return CategoryChip(title: categoryItems[index], mainColor: mainColor);
                  },
                ),
              ),
              SizedBox(height: 22),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'All Doctors',
                    style: TextStyle(
                      fontFamily: AppStyles.fontFamily,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.black,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AllDoctorsScreen(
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
                        color: AppColors.grey,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30),
              Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.bottomLeft,
                children: [
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.fromLTRB(136, 14, 14, 16),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceBlue,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              docName,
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
                                  isDoctorFavorite = !isDoctorFavorite;
                                });
                              },
                              child: Icon(
                                isDoctorFavorite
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
                          docDesc,
                          style: TextStyle(
                            fontFamily: AppStyles.fontFamily,
                            fontSize: 12,
                            height: 1.35,
                            color: AppColors.textMuted,
                          ),
                        ),
                        SizedBox(height: 14),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              width: 92,
                              height: 32,
                              child: ElevatedButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => AppointmentScreen(
                                        primaryColor: mainColor,
                                        backgroundColor: bgColor,
                                        doctorName: docName,
                                        specialty: docSpec,
                                        price: docPrice,
                                        imagePath: avatarPath,
                                      ),
                                    ),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: mainColor,
                                  foregroundColor: AppColors.white,
                                  elevation: 0,
                                  padding: EdgeInsets.zero,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(18),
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
                                  color: AppColors.warning,
                                  size: 18,
                                ),
                                SizedBox(width: 4),
                                Text(
                                  docRating,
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
                  Positioned(
                    left: 12,
                    bottom: 0,
                    child: Image.asset(
                      docImg,
                      width: 118,
                      height: 130,
                      fit: BoxFit.contain,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        height: 74,
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.white,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            NavItem(
              icon: Icons.home_outlined,
              isSelected: currentIndex == 0,
              mainColor: mainColor,
              onTap: () => _onNavTap(0, mainColor),
            ),
            NavItem(
              icon: Icons.access_time,
              isSelected: currentIndex == 1,
              mainColor: mainColor,
              onTap: () => _onNavTap(1, mainColor),
            ),
            NavItem(
              icon: Icons.chat_bubble_outline,
              isSelected: currentIndex == 2,
              mainColor: mainColor,
              onTap: () => _onNavTap(2, mainColor),
            ),
            NavItem(
              icon: Icons.account_circle_outlined,
              isSelected: currentIndex == 3,
              mainColor: mainColor,
              onTap: () => _onNavTap(3, mainColor),
            ),
          ],
        ),
      ),
    );
  }

  void _onNavTap(int index, Color mainColor) {
    setState(() {
      currentIndex = index;
    });
    if (index == 1) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => SelectDateTimeScreen(
            primaryColor: mainColor,
            backgroundColor: widget.backgroundColor ?? AppColors.white,
          ),
        ),
      );
    } else if (index == 3) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => AppointmentScreen(
            primaryColor: mainColor,
            backgroundColor: widget.backgroundColor ?? AppColors.white,
          ),
        ),
      );
    }
  }
}