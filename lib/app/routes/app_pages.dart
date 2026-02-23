import 'package:get/get.dart';
import '../modules/home/home_view.dart';
import '../modules/favorite/favorite_view.dart';

class AppPages {
  static const INITIAL = '/home';

  static final routes = [
    GetPage(
      name: '/home',
      page: () => HomeView(), 
    ),
    GetPage(
      name: '/favorite',
      page: () => FavoriteView(), 
    ),
  ];
}