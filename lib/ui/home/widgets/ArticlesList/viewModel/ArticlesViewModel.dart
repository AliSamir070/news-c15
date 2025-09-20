import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:news_c15/core/remote/network/ApiManager.dart';
import 'package:news_c15/repository/ArticlesRepo.dart';

import '../../../../../data/model/ArticlesResponse/Article.dart';

@injectable
class ArticlesViewModel extends Cubit<ArticlesStates>{
  @factoryMethod
  ArticlesViewModel(this.articlesRepo):super(Loading());
  ArticlesRepo articlesRepo;
  getArticles(String sourceId)async{
    // handle loading
    emit(Loading());
    var response = await articlesRepo.FetchArticles(sourceId);
    response.fold((articles){
emit(Success(articles));
    }, (error){
emit(Error(error));
    });
    /*if(response.status=="error"){
      // server error state
      emit(Error(response.message!));
    }else{
      // success articles state
      emit(Success(response.articles??[]));
    }*/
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