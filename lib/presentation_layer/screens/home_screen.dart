
import 'package:flutter/material.dart';

import '../../constant/app_colors.dart';
import '../../constant/app_texts.dart';
import '../widgets/custom_appbar.dart';
import '../widgets/favorite_body.dart';
import '../widgets/home_body.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;
  final GlobalKey<ScaffoldState> drawerKey = GlobalKey<ScaffoldState>();
List<Widget> currentBody =[
  HomeBody(),
  FavoriteBody(),
];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: drawerKey,
      drawer: Drawer(),
      backgroundColor: AppColors.background,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(80),
        child: CustomAppbar(drawerKey: drawerKey),
      ),
      body: currentBody[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        onTap: (index){
          setState(() {
            currentIndex= index;
          });
        },
        currentIndex: currentIndex,
        selectedItemColor: AppColors.black,
        unselectedItemColor: AppColors.grey,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_filled),
            label: AppTexts.home,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: AppTexts.favorite,
          ),
        ],
      ),
    );
  }
}
