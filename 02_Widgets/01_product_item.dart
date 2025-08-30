//widget extration:
// ignore_for_file: avoid_print, unused_field, unused_import

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/01_Screens/03_update_new_product.dart';
import 'package:flutter_application_1/03_Models/product_modelclass.dart';
import 'package:flutter_application_1/04_Utlis/urls.dart';
import 'package:http/http.dart';

class ProductItem extends StatefulWidget {
  const ProductItem({super.key, required this.product, required this.refreshproductlist});

  final Productmodel product;
  final VoidCallback refreshproductlist;

  @override
  State<ProductItem> createState() => _ProductItemState();
}

class _ProductItemState extends State<ProductItem> {
  bool _deleteinProgress =false;
  @override
  Widget build(BuildContext context) {
    return ListTile(
            leading: CircleAvatar(
              
              /*
              backgroundImage: NetworkImage(product.image),
              onBackgroundImageError: (_, __){
              return Icon(Icons.add);
              },
              */
              //we may use image network at the Circle Avatar
              child: Image.network(
                width: 40,
                widget.product.image, errorBuilder:(_,__,___){
              return Icon(Icons.error_outline, size: 40,);
              },
            ),
          ),
            title: Text('Product Name'),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Code:${widget.product.code}'),
                Row(
                  spacing: 16,
                  children: [
                    Text('Quantity: ${widget.product.quantity}'),
                    Text('Unit Price: ${widget.product.uniprice}'),
                  ],
                ),
              ],
            ),
            trailing: Visibility(
              visible: _deleteinProgress ==false,
              replacement:CircularProgressIndicator( ),
              child: PopupMenuButton<ProductOptions>(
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
                    //print('Delete');
                    _deleteProduct();
                  }
                  else if (selectedOption == ProductOptions.update){
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context)=> updateProductScreen () ), 
                    );
                  }
                },
                ),
            ),
    );
  }

//================================== Product Delete ======================================
Future<void> _deleteProduct()async{

  _deleteinProgress =true;
  setState(() {
    
  });

   Uri uri =Uri.parse(Urls._deleteProductsUrl(widget.product.id));
   Response response =await get(uri);
   debugPrint(response.statusCode.toString());
   debugPrint(response.body);

   if(response.statusCode == 200){
      widget.refreshproductlist(); 
    }
    _deleteinProgress =false;
    setState(() {
      
    });
   }
}


enum ProductOptions {
   update, 
   delete 
}