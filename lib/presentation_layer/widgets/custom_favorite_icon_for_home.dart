import 'package:flutter/material.dart';

import '../../constant/app_colors.dart';
import '../../constant/app_images.dart';
import '../../data_layer/models/meal_model.dart';

class CustomFavoriteIconForHome extends StatefulWidget {
  const CustomFavoriteIconForHome({super.key, required this.index});
  final int index;
  @override
  State<CustomFavoriteIconForHome> createState() => _CustomFavoriteIconForHomeState();
}

class _CustomFavoriteIconForHomeState extends State<CustomFavoriteIconForHome> {

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: GestureDetector(
        onTap: (){
          meals[widget.index].favorite =!meals[widget.index].favorite;
          setState(() {
          });
        },
        child: Container(
          height: meals[widget.index].favorite? 40: 35 ,
          width:  meals[widget.index].favorite? 40: 35,
          decoration:  BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.orange.withValues(alpha: 0.10)
          ),
          child: Center(
            child: Image.asset( meals[widget.index].favorite? AppImages.favoriteImage:AppImages.emptyFavoriteImage,),
          ),
        ),
      ),
    );
  }
}
