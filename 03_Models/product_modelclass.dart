// ignore_for_file: non_constant_identifier_names

/*
Product type Demo:

"_id" :"653432514684214";
"Product Name": "Apple "
"Product Code ": " 2564125"
"Img": "computer"
"Quantity": "100 "
"Unit Price": "10000"
"Total Price": "102135"
*/

class Productmodel {
  late String id;
  late String Name;
  late int code;
  late String image;
  late int quantity;
  late int uniprice ;
  late int totalprice;

  //amra alada kore product niyechi ta lada vabe nijer moddhei kore felbe.
  Productmodel.fromJson( Map <String,dynamic>productJson)
  {
    // ignore: unused_local_variable
      //Product Productmodel = Product();
      id = productJson['_id'];
      Name = productJson['ProductName'];
      code = productJson['ProductName'];
      image = productJson['Img'];
      quantity = productJson['Qty'];
      uniprice = productJson['Uniprice'];
      totalprice = productJson['Total Price'];
  }
}

// Data Conversion. 
/*
je sob class nijer type casting dayitto nije rakhe , [[native to jason or jason to native]]
tader mbole ozo class ba model class ba pojo class
*/