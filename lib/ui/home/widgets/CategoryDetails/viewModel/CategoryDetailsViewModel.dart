import 'package:flutter/material.dart';
import 'package:news_c15/core/remote/network/ApiManager.dart';
import 'package:news_c15/model/SourcesResponse/Source.dart';

class CategoryDetailsViewModel extends ChangeNotifier{
  List<Source>? sources;
  bool isLoading = false;
  String? errorMessage;
  getSources(String category)async{
    try{
      isLoading = true;
      notifyListeners();
      var response = await ApiManager.getSources(category);
      isLoading = false;
      if(response?.status=="error"){
        errorMessage= response?.message;
      }else{
        sources = response?.sources;
      }
      notifyListeners();
    }catch(e){
      isLoading = false;
      print(e.toString());
      errorMessage = e.toString();
      notifyListeners();
    }
  }
}