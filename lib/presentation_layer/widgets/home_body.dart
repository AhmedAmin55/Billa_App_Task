import 'package:flutter/material.dart';

import '../../constant/app_images.dart';
import 'meal_widget.dart';

class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: CustomScrollView(
        physics: BouncingScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(child: Image.asset(AppImages.bannerImage)),
          SliverToBoxAdapter(child: SizedBox(height: 20)),
          MealWidget(),
        ],
      ),
    );
  }
}
