class Urls {
  static const String baseURL = 'http://192.168.0.196:3000/api/v1';
  static const String readProduct = '$baseURL/ReadProduct';
  static const String createProduct = '$baseURL/CreateProduct';
  static const String updateProduct = '$baseURL/UpdateProduct';
  static String deleteProduct(String id) => '$baseURL/DeleteProduct/$id';
  static String searchProduct = '$baseURL/SearchProduct';
}