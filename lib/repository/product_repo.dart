import 'dart:async';
import 'dart:convert';

import 'package:api_implementation/model/product_model.dart';
import 'package:http/http.dart' as http;

class ProductRepo {
  Future<List<ProductModel>> fetchProducts() async {
    try {
      final response = await http.get(
        Uri.parse("https://dummyjson.com/products"),
      );
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        // print("data: $data");
        List<dynamic> productsData = data['products'];

        print("daynamic: $productsData");

        List<ProductModel> productList = productsData
            .map((p) => ProductModel.fromJson(p))
            .toList();

        return productList;
      } else {
        return <ProductModel>[];
      }
    } catch (error) {
      throw Exception(error);
    }
  }
}
