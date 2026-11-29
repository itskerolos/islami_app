import 'package:flutter/material.dart';
import 'package:islami_app/core/theme/app_colors.dart';

class OnBoardingIndicator extends StatelessWidget {
  final int currentPage;
  final int pageCount;
  const OnBoardingIndicator({super.key, required this.currentPage, required this.pageCount});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children:List.generate(
          pageCount,
          (index){
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: currentPage == index ? 30 : 8,
              height: 8,
              decoration: BoxDecoration(
                color: currentPage == index
                    ? AppColors.gold
                    : AppColors.gray,
                borderRadius: BorderRadius.circular(10),
              ),
            );
          }
      )
    );
  }
}
