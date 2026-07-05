import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:yoga_and_diet/pages/library_pages/meditation_pages/yoga_categories.dart';

String url = "Your_URL";

// final provider = Provider.of<ApiProvider>(context);
// provider.

class ApiService {
  static Future<List<dynamic>> getPose() async {
    final uri = Uri.parse("https://yoga-api-nzy4.onrender.com/v1/poses");
    final response = await http.get(uri);
    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);

      List<dynamic> _temp = [];

      for(int i = 0; i < data.length; i++){
        _temp.add(data[i]);
      }

      // print(_temp);


      // print(data[1]['english_name']); //It's fetching the english name
      return _temp;
    } else {
      throw Exception("Failed to load !");
    }
  }

  static Future<List<dynamic>> getCategory() async {
    final uri = Uri.parse("https://yoga-api-nzy4.onrender.com/v1/categories");
    final response = await http.get(uri);
    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);

      List _temp = [];

      for(int i = 0; i < data.length; i++){
        _temp.add(data[i]);
      }

      // print(data[0]["poses"].toString());
      return _temp;
    } else {
      throw Exception("Failed to load !");
    }
  }

  Future<Categories> fetchYoga() async {
    final uri = Uri.parse("https://yoga-api-nzy4.onrender.com/v1/");
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      var mapRes = Categories.fromJson(json.decode(response.body));
      // print(mapRes.categoryDescription);

      return mapRes;
    } else {
      throw Exception("Failed to load !");
    }
  }

  fetchCategories() async {
    final url = "https://yoga-api-nzy4.onrender.com/v1/categories";
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);

      List _temp = [];

      for(int i = 0; i < data.length; i++){
        _temp.add(data[i]['category_name']);
      }

      print(_temp);

      // var mapRes = Categories.fromJson(json.decode(response.body));
      // print(mapRes.categoryDescription);

      // return mapRes;
      // return Categories.fromJson(response.body);
    } else {
      print('Request Failled');
    }
  }

  fetchPoses() async {
    final url = "https://yoga-api-nzy4.onrender.com/v1/poses";
    final response = await http.get(Uri.parse(url));
    // final String pose_name;
    // final String pose_level;
    // final String sanskrit_name;
    // final String pose_desc;
    if (response.statusCode == 200) {
      // pose_name = response.body;
      print(response.body);
    } else {
      print('Request Failled');
    }
  }
}
