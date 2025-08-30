import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_c15/core/remote/network/ApiManager.dart';

import '../../../../../model/ArticlesResponse/Article.dart';

class ArticlesViewModel extends Cubit<ArticlesStates>{
  ArticlesViewModel():super(Loading());
  getArticles(String sourceId)async{
    try{
      // handle loading
      emit(Loading());
      var response = await ApiManager.getArticles(sourceId);
      if(response.status=="error"){
        // server error state
        emit(Error(response.message!));
      }else{
        // success articles state
        emit(Success(response.articles??[]));
      }
    }catch(e){
      // error exception state
      emit(Error(e.toString()));
    }
  }
}

sealed class ArticlesStates{}
class Loading extends ArticlesStates{}
class Success extends ArticlesStates{
  List<Article> articles;
  Success(this.articles);
}
class Error extends ArticlesStates{
  String errorMessage;
  Error(this.errorMessage);
}