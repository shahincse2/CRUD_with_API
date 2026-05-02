import 'dart:convert';
import 'package:crud_with_api/core/utils/urls.dart';
import 'package:crud_with_api/features/model/product_model.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ProductController {
  List<Data> products = [];
  List<Data> searchResults = [];
  bool isLoading = false;

  Future<bool> fetchProducts() async {
    isLoading = true;

    final Uri url = Uri.parse(Urls.readProduct);

    try {
      final response = await http.get(url).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);

        if (response.statusCode == 200 && json['status'] == 'success') {
          final model = ProductModel.fromJson(json);
          products = model.data ?? [];
          return true;
        } else {
          debugPrint("API status fail");
          return false;
        }
      } else {
        debugPrint("Status Code: ${response.statusCode}");
        return false;
      }
    } catch (e) {
      debugPrint("Error: $e");
      return false;
    } finally {
      isLoading = false;
    }
  }

  Future<bool> createProduct({
    required String name,
    required String unitPrice,
    required String productCode,
    required String totalPrice,
    required String img,
    required String qty,
  }) async {
    final Uri url = Uri.parse(Urls.createProduct);

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "ProductName": name,
          "ProductCode": productCode,
          "Qty": qty,
          "UnitPrice": unitPrice,
          "Img": img,
        }),
      );

      debugPrint("Create Response: ${response.body}");

      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      } else {
        debugPrint('Create Failed: ${response.body}');
        return false;
      }
    } catch (e) {
      debugPrint('Error: $e');
      return false;
    }
  }

  Future<bool> deleteProduct(String id) async {
    final Uri url = Uri.parse(Urls.deleteProduct(id));
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        if (json['status'] == 'success') {
          return true;
        } else {
          debugPrint('Delete Failed: ${response.body}');
          return false;
        }
      } else {
        debugPrint('Status Code: ${response.statusCode}');
        return false;
      }
    } catch (e) {
      debugPrint('Error: $e');
      return false;
    }
  }

  Future<bool> updateProduct({
    required String id,
    required String name,
    required String unitPrice,
    required String productCode,
    required String totalPrice,
    required String img,
    required String qty,
  }) async {

    final Uri url = Uri.parse("${Urls.updateProduct}/$id");

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'ProductName': name,
          'UnitPrice': unitPrice,
          'Qty': qty,
          'ProductCode': productCode,
          'Img': img,
        }),
      );

      debugPrint("Update Response: ${response.body}");

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        return json['status'] == 'success';
      } else {
        debugPrint('Status Code: ${response.statusCode}');
        return false;
      }

    } catch (e) {
      debugPrint('Error: $e');
      return false;
    }
  }
  
  Future<bool> searchProduct(String keyword) async {

    if (keyword.isEmpty) {
      searchResults = [];
      return true;
    }

    final Uri url = Uri.parse("${Urls.searchProduct}?keyword=$keyword");

    try{
      final response = await http.get(url);
      debugPrint("Search Response: ${response.body}");

      if(response.statusCode == 200){
        final json = jsonDecode(response.body);
        if(json['status'] == 'success'){
          final model = ProductModel.fromJson(json);
          searchResults = model.data ?? [];
          return true;
        }
      }
      return false;
    } catch (e){
      debugPrint("Search Error: $e");
      return false;
    }

  }
}
