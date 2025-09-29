import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:guidebook/theme/colors.dart';

class MainHomeScreen extends StatefulWidget {
  const MainHomeScreen({super.key});

  @override
  State<MainHomeScreen> createState() => _MainHomeScreenState();
}

class _MainHomeScreenState extends State<MainHomeScreen> {
  late ThemeColors current;
  bool isLogin = false;

  @override
  void initState() {
    super.initState();
    current = themeMap["라이트"]!;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              "assets/images/bgs/background.png",
              fit: BoxFit.cover,
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "With Walk",
                  style: TextStyle(
                    fontSize: 48.sp,
                    color: current.fontThird,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  "걸음을 기록하고, 함께 나누자",
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: current.fontThird,
                    fontWeight: FontWeight.normal,
                  ),
                ),

                SizedBox(height: 60.h),
                (isLogin) ? yesLogin() : notLogin(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget notLogin() {
    return Column(
      children: [
        Container(
          width: 200.w,
          height: 36.h,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20.r),
            color: current.btn,
          ),
          child: Text(
            "로그인",
            style: TextStyle(
              fontSize: 16.sp,
              color: current.btnText,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        SizedBox(height: 10.h),
        Container(
          width: 200.w,
          height: 36.h,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20.r),
            color: current.bg,
            border: Border.all(color: current.btnBorder),
          ),
          child: Text(
            "회원가입",
            style: TextStyle(
              fontSize: 16.sp,
              color: current.btn,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        SizedBox(height: 10.h),
      ],
    );
  }

  Widget yesLogin() {
    return Column(children: [

      ],
    );
  }
}
