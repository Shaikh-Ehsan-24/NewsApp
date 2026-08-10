import 'package:news_app/model/Categories.dart';

import 'package:news_app/service/newsapi.dart';

class NewsViewModel {

  final _news = Newsapi();


  Future<Categories> getcategory(String? catergory)async{
    final response = await _news.getcategories(catergory);
    return response;
  }





}