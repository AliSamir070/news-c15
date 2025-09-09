import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:news_c15/core/resources/AppConstants.dart';
import 'package:news_c15/model/ArticlesResponse/ArticlesResponse.dart';
import 'package:news_c15/model/SourcesResponse/SourcesResponse.dart';

@singleton
class ApiManager{
  static Dio dio = Dio(
    BaseOptions(
      baseUrl: "https://newsapi.org"
    )
  );

  Future<SourcesResponse> getSources(String category)async{
    // &category=sports
    var response = await dio.get("/v2/top-headlines/sources",queryParameters: {
      "apiKey":apiKey,
      "category":category
    });
    var sourceResponse = SourcesResponse.fromJson(response.data);
    return sourceResponse;
  }

  Future<ArticlesResponse> getArticles(String source)async{
    var response = await dio.get("/v2/everything",queryParameters: {
      "sources":source,
      "apiKey":apiKey
    });
    ArticlesResponse articlesResponse = ArticlesResponse.fromJson(response.data);
    return articlesResponse;
  }
}
