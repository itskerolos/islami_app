import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:islami_app/core/routes/app_routes.dart';
import 'package:islami_app/core/theme/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 4),(){
      Navigator.pushReplacementNamed(context, AppRoutes.onBoarding);
    });
    super.initState();

  }
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Stack(
        children: [
          Image.asset("assets/images/spalsh_bg.png",fit: .cover,),
          Center(
              child: ZoomIn(
                duration: Duration(milliseconds: 800),
                  child: Image.asset("assets/images/islami_logo.png",width: size.width*0.4),
              ),
          ),
          Positioned(
            right: 0,
            left: 0,
            top: size.height*0.05,
            child: ZoomIn(
              duration: Duration(milliseconds: 800),
                child: Image.asset("assets/images/mosque.png",),
            ),
          ),
          Positioned(
            right: size.width*0.01,
            top: 0,
            child: SlideInDown(
              duration: Duration(milliseconds: 800),
                child: Image.asset("assets/images/glow.png",),
            ),
          ),
          Positioned(
              right: 0,
              bottom: size.height*0.15,
              child: SlideInRight(
                  duration: Duration(milliseconds: 800),
                  child: Image.asset("assets/images/shape.png",)),
          ),
          Positioned(
            left: 0,
            top: size.height*0.2,
            child: SlideInLeft(
              duration: Duration(milliseconds: 800),
              child: Transform.flip(
                flipX: true,
                child: Image.asset("assets/images/shape.png",),
              ),
            ),
          ),
          Positioned(
            right: 0,
            left: 0,
            bottom: size.height*0.05,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SlideInUp(
                  duration: Duration(milliseconds: 800),
                  child: Image.asset(
                    "assets/images/img_branding.png",
                  width: size.width*0.5,
                  ),
                ),
              ],
            ),
          ),

        ],
      ),
    );
  }
}
