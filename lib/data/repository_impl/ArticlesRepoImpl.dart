import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:news_c15/data/datasource/ArticlesDataSource.dart';
import 'package:news_c15/model/ArticlesResponse/Article.dart';
import 'package:news_c15/repository/ArticlesRepo.dart';
@Injectable(as: ArticlesRepo)
class ArticlesRepoImpl extends ArticlesRepo{
  ArticlesDataSource apiImpl;
  @factoryMethod
  ArticlesRepoImpl(this.apiImpl);
  @override
  Future<Either<List<Article>, String>> FetchArticles(String sourceId) {
    return apiImpl.FetchArticles(sourceId);
  }

}