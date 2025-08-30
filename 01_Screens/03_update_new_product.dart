// ignore_for_file: camel_case_types, unused_element

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/02_Widgets/02_snackbar_message.dart';
import 'package:flutter_application_1/03_Models/product_modelclass.dart';
import 'package:http/http.dart';
//import 'package:url/url.dart';

class updateProductScreen extends StatefulWidget {
  const updateProductScreen({super.key, required this.product});
  final Productmodel product;

  @override
  State< updateProductScreen> createState() => _updateProductScreenState();
}

class _updateProductScreenState extends State<updateProductScreen> {
  // ignore: prefer_final_fields, unused_field
  bool _addproductinprogress =false;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _codeController = TextEditingController();
  final TextEditingController _quantityController = TextEditingController();
  final TextEditingController _priceController = TextEditingController(); 
  final TextEditingController _imageURlController = TextEditingController();

  @override
  void initState(){
    super.initState();
    _nameController.text = widget.product.Name;
    _codeController.text = widget.product.code.toString();
    _quantityController.text = widget.product.quantity.toString();
    _imageURlController.text = widget.product.image;

    
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Update Product')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
          children: [
            TextFormField(
              controller: _nameController,
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                hintText: 'Product Name',
                labelText: 'Product Name'),
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: _codeController,
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                hintText: 'Product Code',
                labelText: 'Product Code'),
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: _quantityController,
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                hintText: 'Qauntity',
                labelText: 'Quantity'),
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: _priceController,
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                hintText: 'Unit Price',
                labelText: 'Unit Price'),
            ),SizedBox(height: 15),
            TextFormField(
              controller: _imageURlController,
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                hintText: 'Image Url',
                labelText: 'Image Url'),
            ),SizedBox(height: 15),
            
            Visibility(  //child er widget visible thakbe kina
            visible: _addproductinprogress == false,
            replacement: Center(
              child: CircularProgressIndicator(),
            ),
              child: FilledButton(onPressed: (){}, 
              child: Text('Update Product')
              ),
            )
          ],),
        ),
      ),
    );
  }

  Future <void> _onTapAddProduct()async{
    if(_formKey.currentState!.validate()==false){
      return;
    }

    _addproductinprogress = true;
    setState(() {
      
    });
  
  //Prepare the url to request  
  // ignore: unused_local_variable
  Uri uri = Uri.parse('http://35.73.30.144:2008/api/v1');
  
  //prepare data
  // ignore: unused_local_variable, non_constant_identifier_names
  int TotalPrice = int.parse(_priceController.text) * int.parse(_quantityController.text);
  
  // ignore: unused_local_variable
  Map <String,dynamic> requestBody = {
        "ProductName": _nameController.text.trim(),
        "ProductCode": int.parse(_codeController.text.trim()),
        "Img": _imageURlController.text.trim(),
        "Qty": int.parse(_quantityController.text.trim()),
        "UnitPrice": int.parse(_priceController.text.trim()),
        "TotalPrice": TotalPrice
    };
  
  
  //Request with data
  Response response = await post(
    uri,
    //headers: 'Content-Type': 'Application/json' , //datatype bole dite hobe 
    body: jsonEncode(requestBody));
    // ignore: avoid_print
     print(response.body); //we may use the "reponse.statusCode"
    //print(response.statusCode)

    
    if(response.statusCode == 200){
      final decodedjson =jsonDecode(response.body);
      if (decodedjson['status']=='success'){
        _cleartextfeild();
        
        /*
        // ignore: use_build_context_synchronously
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content:Text('Product created Sucessfully')));
          */

        showSnackBarMessage(BuildContext, 'Product Created Successfully');
      }
      else{
        // ignore: unused_local_variable
        String errorMessage = decodedjson['data'];
        
        /*
        // ignore: use_build_context_synchronously
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(decodedjson))
        );
        */
        //use the extra widgets
        showSnackBarMessage(BuildContext, errorMessage);
      }
    }
  
}

Future <void> _updateProduct() async{
  if(_formKey.currentState?.validate()==false){
    return;
  }
}  


void _cleartextfeild(){
  _nameController.clear();
  _codeController.clear();
  _priceController.clear();
  _quantityController.clear();
  _imageURlController.clear();
}


@override
void dispose() {
  _nameController.dispose();
  _codeController.dispose();
  _quantityController.dispose();
  _priceController.dispose();
  _imageURlController.dispose();
  super.dispose();
  }
}