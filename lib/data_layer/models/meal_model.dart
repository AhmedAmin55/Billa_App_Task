import '../../constant/app_images.dart';
import '../../constant/app_texts.dart';

class MealModel {
  String mealImage, mealName;
  double mealPrice;
  bool favorite;

  MealModel({
    required this.mealImage,
    required this.mealName,
    required this.mealPrice,
    this.favorite = false,
  });
}

List<MealModel> meals = [
  MealModel(
    mealImage: AppImages.beafBurgerImage,
    mealName: AppTexts.beafBurger,
    mealPrice: 7.5,
  ),
  MealModel(
    mealImage: AppImages.spicyShrimpImage,
    mealName: AppTexts.spicyShrimp,
    mealPrice: 9.5,
  ),
  MealModel(
    mealImage: AppImages.crispyZingerImage,
    mealName: AppTexts.crispyZinger,
    mealPrice: 5.5,
  ),
  MealModel(
    mealImage: AppImages.meatShawermaImage,
    mealName: AppTexts.meatShawerma,
    mealPrice: 6.5,
  ),
  MealModel(
    mealImage: AppImages.pizzaImage,
    mealName: AppTexts.pizza,
    mealPrice: 4.5,
  ),
  MealModel(
    mealImage: AppImages.beafBurgerImage,
    mealName: AppTexts.beafBurger,
    mealPrice: 7.5,
  ),  MealModel(
    mealImage: AppImages.beafBurgerImage,
    mealName: AppTexts.beafBurger,
    mealPrice: 7.5,
  ),  MealModel(
    mealImage: AppImages.beafBurgerImage,
    mealName: AppTexts.beafBurger,
    mealPrice: 7.5,
  ),  MealModel(
    mealImage: AppImages.beafBurgerImage,
    mealName: AppTexts.beafBurger,
    mealPrice: 7.5,
  ),  MealModel(
    mealImage: AppImages.beafBurgerImage,
    mealName: AppTexts.beafBurger,
    mealPrice: 7.5,
  ),
];
