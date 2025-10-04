import 'dart:convert';

import 'package:dummy_app/home_service.dart';
import 'package:dummy_app/product_model.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class HomeController extends GetxController {
  // HomeService homeService = HomeService();
  late HomeService homeService;
  List<ProductModel> products = [];

  bool isLoading = false;

  @override
  void onInit() {
    homeService = HomeService();
    getCategories();
    // TODO: implement onInit
    super.onInit();

  }

  void getCategories() async {
    try {
      isLoading = true;
      update();
      http.Response response = await homeService.getProducts();
      if(response.statusCode==200){
        // print(response.body);
        var data = jsonDecode(response.body);
        for(int i =0; i< data.length;i++){
          products.add(ProductModel.fromJson(data[i]));
        }

      }
      isLoading = false;
      update();
    } catch (e) {
      print(e);
    }
  }
}
