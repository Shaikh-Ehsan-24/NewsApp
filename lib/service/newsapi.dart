
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:news_app/model/Categories.dart';

class Newsapi {


  Future<Categories> getcategories(String? catergory) async {
    String uri = "https://newsapi.org/v2/everything?q=$catergory&apiKey=9e333a95c93e42fe9cedeed312660153";
    final response = await http.get(Uri.parse(uri));
    if(response.statusCode==200){
      final body = jsonDecode(response.body);
      return Categories.fromJson(body);
    }
    throw "Something wont wrong";
  }

}