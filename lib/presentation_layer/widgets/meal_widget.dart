

import 'package:flutter/material.dart';

import '../../constant/app_colors.dart';
import '../../data_layer/models/meal_model.dart';
import 'custom_favorite_icon_for_home.dart';

class MealWidget extends StatelessWidget {
  const MealWidget({super.key,});


  @override
  Widget build(BuildContext context) {
    return  SliverGrid.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
      ),
      itemCount: meals.length,
      itemBuilder: (ctx, index) =>  Stack(
        alignment: Alignment.topRight,
        children: [
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: AppColors.white,
            ),
            child: Column(
              children: [
                SizedBox(height: 10,),
                Flexible(child: Image.asset(meals[index].mealImage)),
                Text(meals[index].mealName,style: TextStyle(
                  fontSize: 14,
                  fontFamily: "Roboto",
                  fontWeight: FontWeight.w700
                ),),
                SizedBox(height: 10,),
                Text("${meals[index].mealPrice} \$",style: TextStyle(
                  color: AppColors.orange,
                    fontSize: 17,
                    fontFamily: "Roboto",
                    fontWeight: FontWeight.w700
                ),),
                SizedBox(height: 20),
              ],
            ),
          ),
          CustomFavoriteIconForHome(index: index,)
        ],
      )
    );
  }
}
