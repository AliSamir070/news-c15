import 'package:flutter/material.dart';
import 'package:news_c15/core/remote/network/ApiManager.dart';
import 'package:news_c15/model/ArticlesResponse/Article.dart';

class ArticlesViewModel extends ChangeNotifier{
  List<Article>? articles;
  String? errorMessage;
  bool isLoading = false;
  getArticles(String source)async{
    try{
      // handle loading logic
      isLoading = true;
      notifyListeners();
      var response = await ApiManager.getArticles(source);
      isLoading = false;
      if(response.status=="error"){
        // handle server error logic
        errorMessage = response.message;
        notifyListeners();
      }else{
        // handle success articles list logic
        articles = response.articles;
        notifyListeners();
      }
    }catch(e){
      // handle exception error logic
      isLoading = false;
      errorMessage = e.toString();
      notifyListeners();
    }
  }
}