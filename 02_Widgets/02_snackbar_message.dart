// ignore_for_file: file_names

import 'package:flutter/material.dart';

// ignore: avoid_types_as_parameter_names, non_constant_identifier_names
void showSnackBarMessage(BuildContext, String title){ 
  ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content:Text(title)));
}
