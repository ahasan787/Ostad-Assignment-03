// ignore_for_file: avoid_print, prefer_final_fields, unused_element, unused_local_variable, unused_field

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/03_Models/product_modelclass.dart';
import 'package:flutter_application_1/01_Screens/02_add_new_product.dart';
// ignore: unused_import
import 'package:flutter_application_1/01_Screens/03_update_new_product.dart';
import 'package:flutter_application_1/04_Utlis/urls.dart';
import 'package:flutter_application_1/02_Widgets/01_product_item.dart';
import 'package:http/http.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Productmodel> _productList =[];
  bool _getProductProgress = false;

  @override
  void initState(){
    super.initState();
    _getProductList();
  }
  //================================== Product Update ======================================

  Future<void> _getProductList()async{
    _productList.clear();
    _getProductProgress = true;
    setState(() {
      
    });
   Uri uri =Uri.parse(Urls._getProductsUrl);
   Response response =await get(uri);

   debugPrint(response.statusCode.toString());
   debugPrint(response.body);

   if(response.statusCode == 200){
    final decodedJson = jsonDecode(response.body);
    for(Map<String,dynamic> productJson in decodedJson['data']){
      
      /*
      Product product = Product();
      product.id = productJson['_id'];
      product.Name = productJson['ProductName'];
      product.code = productJson['ProductName'];
      product.image = productJson['Img'];
      product.quantity = productJson['Qty'];
      product.uniprice = productJson['Uniprice'];
      product.totalprice = productJson['Total Price'];
      */  //Already amra product model class e niye ggechi 
      
      Productmodel productmodel  = Productmodel.fromJson(productJson);
      _productList.add(productmodel); //chaile directly ow diye jeto
    }
   }
    _getProductProgress =false;
    setState(() {
      
    });

  }
  @override
  Widget build(BuildContext context) {
    ProductOptions options = ProductOptions.update;
    return Scaffold(
      appBar: AppBar(title: Text('Product List'),
      actions: [IconButton(onPressed: (){
        _getProductList();
      }, icon: Icon(Icons.refresh))],),

      body: 
      Visibility(
        visible: _getProductProgress=false,
        replacement: Center(
          child: CircularProgressIndicator(),
        ),
        child: ListView.separated(
          itemCount: _productList.length,
          itemBuilder: (context, index){
            return ProductItem(
              product: _productList[index],
              refreshproductlist: () {
                _getProductList();
              },
            );
        
             /*
            //===================================================Widget Extration==========================
            ListTile(
              leading: CircleAvatar(),
              title: Text('Product Name'),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Code:12547963'),
                  Row(
                    spacing: 16,
                    children: [
                      Text('Quantity: 10'),
                      Text('Price: \$85.99'),
                    ],
                  ),
                ],
              ),
              trailing: PopupMenuButton<ProductOptions>(
                itemBuilder:(context){
                  return [
                    PopupMenuItem(
                      value: ProductOptions.update ,
                      child: Text('Update')),
                    PopupMenuItem(
                      value: ProductOptions.delete,
                      child: Text('Delete'))
                  ];
                },
                onSelected: (ProductOptions selectedOption){
                  if(selectedOption == ProductOptions.delete){
                    print('Delete');
                  }
                  else if (selectedOption == ProductOptions.update){
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context)=> updateProductScreen () ), 
                    );
                  }
                },
                ),
            );
            */
          //===================================================Widget Extration==========================
        
        
          },
          separatorBuilder: (context, index) {
            return Divider(
              indent: 70,
            );
          },
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddNewProductScreen(),
            ),
          );
        },
        child: Icon(Icons.add),
      ),
    );

  }
}

      
enum ProductOptions {
   update, 
   delete 
}