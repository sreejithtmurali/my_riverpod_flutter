import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:my_riverpod_flutter/models/ProductsAll.dart';

import '../models/User.dart';
class Apiserviece {
  final baseUrl="https://dummyjson.com/products";

  Future<List<Products>?> fetchproducts() async {
    final Uri url=Uri.parse("$baseUrl");
    try{
      final response=await http.get(url);
      if(response.statusCode==200){
       var json=jsonDecode(response.body);
       var all=ProductsAll.fromJson(json);
       return all.products;
      }

    }catch (e){
      print(e);
    }
  }



  Future<User?> login({required String email, required String password}) async {
    Uri uri = Uri.parse("https://freeapi.luminartechnohub.com/login");
    var headers = {
      "Content-Type": "application/json",
      "accept": "application/json",
    };
    var body = jsonEncode({"email": email, "password": password});
    try {
      var response = await http.post(uri, headers: headers, body: body);
      if (response.statusCode == 200) {
        var json = jsonDecode(response.body);
        return User.fromJson(json);
      }
    } catch (e) {
      print(e);
    }
  }
}