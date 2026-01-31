import 'package:flutter/material.dart';
import 'controller/recommended_product_controller.dart';
import 'pages/home/food/recommended_food_detail.dart';
import 'package:food_delivery_dbestech/routes/route_helper.dart';
import 'package:get/get.dart';
import 'pages/home/food_page_body.dart';
import 'controller/cart_controller.dart';
import 'controller/popular_product_controller.dart';
import 'pages/home/splash/splash_page.dart';
import 'helper/dependencies.dart' as dep;
import 'pages/cart/cart_page.dart';
import 'pages/home/food/popular_food_detail.dart';
import 'pages/home/food/recommended_food_detail.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dep.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    Get.find<CartController>().getCartData();
    return GetBuilder<PopularProductController>(builder: (_) {
      return GetBuilder<RecommendedProductController>(builder: (_) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Flutter Demo',
          theme: ThemeData(
            primarySwatch: Colors.teal,
          ),
          initialRoute: RouteHelper.getSplash(),
          getPages: RouteHelper.routes,
        );
      });
    });
  }
}
