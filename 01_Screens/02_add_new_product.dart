// ignore_for_file: unused_field

import 'package:flutter/material.dart';

class AddNewProductScreen extends StatefulWidget {
  const AddNewProductScreen({super.key});

  @override
  State<AddNewProductScreen> createState() => _AddNewProductScreenState();
}

class _AddNewProductScreenState extends State<AddNewProductScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _codeController = TextEditingController();
  final TextEditingController _quantityController = TextEditingController();
  final TextEditingController _priceController = TextEditingController(); 
  final TextEditingController _imageURlController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add New Product')),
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
                // ignore: body_might_complete_normally_nullable
                validator:(String ? value) {
                  if (value?.trim().isEmpty ?? true){
                      return 'Enter your Product Name';
                  }
                  return null;
                }
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: _codeController,
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                hintText: 'Product Code',
                labelText: 'Product Code'),
                // ignore: body_might_complete_normally_nullable
                validator:(String ? value) {
                  if (value?.trim().isEmpty ?? true){
                      return 'Enter your Product Code';
                  }
                  return null;
                }
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: _quantityController,
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                hintText: 'Qauntity',
                labelText: 'Quantity'),
                // ignore: body_might_complete_normally_nullable
                validator:(String ? value) {
                  if (value?.trim().isEmpty ?? true){
                      return 'Enter your Product Quantity';
                  }
                  return null;
                }
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: _priceController,
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                hintText: 'Unit Price',
                labelText: 'Unit Price'),
                // ignore: body_might_complete_normally_nullable
                validator:(String ? value) {
                  if (value?.trim().isEmpty ?? true){
                      return 'Enter your Product Unit Price';
                  }
                  return null;
                }
            ),SizedBox(height: 15),
            TextFormField(
              controller: _imageURlController,
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                hintText: 'Image Url',
                labelText: 'Image Url'),
                // ignore: body_might_complete_normally_nullable
                validator:(String ? value) {
                  if (value?.trim().isEmpty ?? true){
                      return 'Enter your Product URL';
                  }
                  return null;
                }
            ),SizedBox(height: 15),
            FilledButton(onPressed: (){}, 
            child: Text('Add Product')
            )
          ],),
        ),
      ),
    );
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
