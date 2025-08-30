import 'package:flutter/material.dart';

import '../../constant/app_colors.dart';
import '../../constant/app_images.dart';
import '../../constant/app_texts.dart';
import '../../data_layer/models/meal_model.dart';

class FavoriteBody extends StatefulWidget {
  const FavoriteBody({super.key});

  @override
  State<FavoriteBody> createState() => _FavoriteBodyState();
}

class _FavoriteBodyState extends State<FavoriteBody> {

  @override
  Widget build(BuildContext context) {
    List<MealModel> favoriteList = meals
        .where((element) => element.favorite == true)
        .toList();
    return favoriteList.isEmpty
        ? Center(child: Text(AppTexts.noFavorites))
        : Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: ListView.builder(
              itemCount: favoriteList.length,
              itemBuilder: (ctx, index) => Card(
                color: AppColors.white,
                child: ListTile(
                  minTileHeight: 100,
                  leading: SizedBox(
                    width: 80,
                    height: 80,
                    child: Image.asset(
                      favoriteList[index].mealImage,
                      fit: BoxFit.cover,
                    ),
                  ),
                  title: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        favoriteList[index].mealName,
                        style: TextStyle(
                          fontSize: 14,
                          fontFamily: "Roboto",
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "${favoriteList[index].mealPrice} \$",
                        style: TextStyle(
                          color: AppColors.orange,
                          fontSize: 17,
                          fontFamily: "Roboto",
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  trailing: GestureDetector(
                    onTap: () {
                      setState(() {
                        favoriteList[index].favorite = false;
                      });
                    },
                    child: Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.orange.withValues(alpha: 0.10),
                      ),
                      child: Center(
                        child: Image.asset(
                            AppImages.favoriteImage),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
  }
}
