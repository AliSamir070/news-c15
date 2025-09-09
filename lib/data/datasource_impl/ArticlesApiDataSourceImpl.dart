import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:news_c15/core/remote/network/ApiManager.dart';
import 'package:news_c15/data/datasource/ArticlesDataSource.dart';
import 'package:news_c15/model/ArticlesResponse/Article.dart';
@Injectable(as:ArticlesDataSource )
class ArticlesApiDataSourceImpl extends ArticlesDataSource{
  ApiManager apiManager;
  @factoryMethod
  ArticlesApiDataSourceImpl(this.apiManager);
  @override
  Future<Either<List<Article>, String>> FetchArticles(String sourceId) async{
    try{
      var response = await apiManager.getArticles(sourceId);
      if(response.status=="error"){
        // server error
        return Right(response.message!);
      }else{
        // success
        return Left(response.articles??[]);
      }
    }catch(e){
      return Right(e.toString());
    }
  }

}