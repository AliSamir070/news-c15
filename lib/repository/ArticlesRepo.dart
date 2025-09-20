import 'package:dartz/dartz.dart';

import '../data/model/ArticlesResponse/Article.dart';


abstract class ArticlesRepo{
  Future<Either<List<Article>, String>> FetchArticles(String sourceId);
}