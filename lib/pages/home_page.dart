import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:footware_client/controller/home_controller.dart';
import 'package:footware_client/controller/login_controller.dart';
import 'package:footware_client/pages/login_page.dart';
import 'package:footware_client/pages/product_description_page.dart';
import 'package:footware_client/widgets/product_card.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_storage/get_storage.dart';

import '../widgets/drop_down_btn.dart';
import '../widgets/multi_select_drop_down.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (ctrl) {
      return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text(
            "Footware Store", style: TextStyle(fontWeight: FontWeight.bold),),
          actions: [
            IconButton(onPressed: () {
              GetStorage box = GetStorage();
              box.erase();
              Get.offAll(LoginPage());
            },
                icon: Icon(Icons.logout))

          ],
        ),
        body: Column(
          children: [
            SizedBox(
                height: 50,
                child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 5,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.all(6),
                        child: Chip(label: Text('Category')),
                      );
                    })

            ),
            Row(
              children: [
                Flexible(
                  child: DropDownBtn(items: [
                    'Rs: Low to High',
                    'Rs: High to Low'
                  ],
                    selectedItemsText: 'Sort', onSelected: (selected) {

                    },),
                ),
                Flexible(child: MultiSelectDropDown(items: [
                  "item1",
                  'item2',
                  'item3'
                ],
                  onSelectionChanged: (selectedItems) {},

                ))
              ],
            ),
            Expanded(
              child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.8,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                  ),
                  itemCount: ctrl.products.length,
                  itemBuilder: (context, index) {
                    return ProductCard(
                      name: ctrl.products[index].name??'no name',
                      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQJpUxjyy6HuEipPqEgerbKkCTBU6cskmRt0g&s',
                      price: ctrl.products[index].price??00,

                      offerTag: '20 % off',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (
                              context) => const ProductDescriptionPage()),
                        );
                      },

                    );
                  }),
            )
          ],
        ),
      );
    });
  }
}
