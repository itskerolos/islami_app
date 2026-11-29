import 'package:flutter/material.dart';
import 'package:islami_app/core/routes/app_routes.dart';
import 'package:islami_app/core/theme/app_colors.dart';
import 'package:islami_app/core/theme/app_fonts.dart';
import 'package:islami_app/models/on_boarding_model.dart';

import 'widgets/on_boarding_indicator.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {

  final List<OnBoardingModel> _onBoardingList =[
    OnBoardingModel(
        image: "assets/images/group1.png",
        title: "Welcome To Islami App",
    ),
    OnBoardingModel(
      image: "assets/images/group2.png",
      title: "Welcome To Islami",
      description: "We Are Very Excited To Have You In Our Community",
    ),
    OnBoardingModel(
      image: "assets/images/group3.png",
      title: "Reading the Quran",
      description: "Read, and your Lord is the Most Generous",
    ),
    OnBoardingModel(
      image: "assets/images/group4.png",
      title: "Bearish",
      description: "Praise the name of your Lord, the Most High",
    ),
    OnBoardingModel(
      image: "assets/images/group5.png",
      title: "Holy Quran Radio",
      description: "You can listen to the Holy Quran Radio through the application for free and easily",
    ),
  ];
  final PageController _pageController = PageController();
  int currentPage = 0;
  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColors.black,
      body: SafeArea(
        child: Column(
          children: [
            Image.asset("assets/images/logo_on_bord.png"),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index){
                  setState(() {
                    currentPage = index;
                  });
                },
                itemCount: _onBoardingList.length,
                  itemBuilder: (context,index){
                    final onboarding = _onBoardingList[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Column(
                      spacing: 39.5,
                      children: [
                        Image.asset(onboarding.image,width: size.width*0.80,),
                        Text(onboarding.title,style:titleLarge(24,.w700, AppColors.gold),),
                        if (onboarding.description != null)
                          Text(
                            onboarding.description!,
                            style: titleLarge(20, .w700, AppColors.gold),
                          textAlign: TextAlign.center,
                          ),
                      ],
                    ),
                  );
                  }
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (currentPage != 0)
                  TextButton(
                    onPressed: _previousPage,
                    child: Text(
                      'Back',
                      style:titleMedium(16, .w700, AppColors.gold),
                    ),
                  )
                else
                  const SizedBox(width: 60),
                OnBoardingIndicator(
                  currentPage: currentPage,
                  pageCount: _onBoardingList.length,
                ),
                TextButton(
                  onPressed: () {
                    if (currentPage == _onBoardingList.length - 1) {
                      Navigator.pushReplacementNamed(context, AppRoutes.home);
                    } else {
                      _nextPage();
                    }
                  },
                  child: Text(
                    style:titleMedium(16, .w700, AppColors.gold) ,
                    currentPage == _onBoardingList.length - 1
                        ? 'Finish'
                        : 'Next',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
  void _nextPage() {
    _pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }
  void _previousPage() {
    _pageController.previousPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }
}

