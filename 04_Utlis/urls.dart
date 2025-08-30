// ignore_for_file: prefer_typing_uninitialized_variables, unused_element

class Urls {
  static const String _baseUrl = 'http://35.73.30.144:2008/api/v1';
  // ignore: unused_field
  static const String _getProductsUrl = '$_baseUrl/ReadProduct';
  //static String _deleteProductsUrl(String id) => '$_baseUrl/DeleteProduct/$id';

  //eta alernatively evabe likekha jay:
  static String _deleteProductsUrl(String id) {
    return '$_baseUrl/DeleteProduct/$id';
  } 
}
