import 'package:dummy_app/home_controller.dart';
import 'package:dummy_app/product_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  HomeController homeController = Get.put(HomeController());
  @override
  Widget build(BuildContext context) {
    return homeController.isLoading
        ? Center(child: CircularProgressIndicator())
        : Scaffold(
            appBar: AppBar(title: Text('Get API Integration')),
            body: GetBuilder<HomeController>(
              builder: (controller) => ListView.builder(
                itemCount: homeController.products.length,
                itemBuilder: (context, index) {
                  ProductModel product = homeController.products[index];
                  return Card(
                    child: ListTile(
                      leading: Image.network(product.image!),
                      title: Text(product.title!),
                      subtitle: Text(product.description!),
                    ),
                  );
                },
              ),
            ),
          );
  }
}
