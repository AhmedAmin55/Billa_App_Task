import 'package:flutter/material.dart';

import '../../constant/app_colors.dart';
import '../../constant/app_images.dart';
import '../../constant/app_texts.dart';

class CustomAppbar extends StatelessWidget {
  const CustomAppbar({super.key, required this.drawerKey});
 final GlobalKey<ScaffoldState> drawerKey;
  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.background,
      elevation:0 ,
      leadingWidth: 45,
      leading: Padding(
        padding: const EdgeInsets.only(left: 20),
        child: GestureDetector(
          onTap: (){
            drawerKey.currentState!.openDrawer();
          },
          child: Image.asset(AppImages.menuImage,),
        ),
      ),
      centerTitle :true,
      title: Text(AppTexts.billa,style: TextStyle(
        fontFamily: "Rye",
        fontSize: 25,
      ),),
    );
  }
}
