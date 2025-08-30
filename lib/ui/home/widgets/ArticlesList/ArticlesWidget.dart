import 'package:flutter/material.dart';
import 'package:news_c15/core/remote/network/ApiManager.dart';
import 'package:news_c15/model/SourcesResponse/Source.dart';
import 'package:news_c15/ui/home/widgets/ArticlesList/viewModel/ArticlesViewModel.dart';
import 'package:provider/provider.dart';

import 'ArticleItem.dart';


class ArticlesWidget extends StatelessWidget {
  Source source;
  ArticlesWidget(this.source);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
        create: (context) => ArticlesViewModel()..getArticles(source.id!),
        child: Consumer<ArticlesViewModel>(
          builder: (context, viewModel, child) {
            if(viewModel.isLoading){
              return Center(child: CircularProgressIndicator(),);
            }
            if(viewModel.errorMessage!=null){
              return Center(child: Text(viewModel.errorMessage!),);
            }
            var articles = viewModel.articles??[];
            return ListView.separated(
                itemBuilder: (context, index) =>ArticleItem(articles[index]) ,
                separatorBuilder: (context, index) => SizedBox(height: 16,),
                itemCount: articles.length);
          },
        ),
    )/*FutureBuilder(
        future: ApiManager.getArticles(source.id!),
        builder: (context, snapshot) {
            if(snapshot.connectionState == ConnectionState.waiting){
              return Center(child: CircularProgressIndicator(),);
            }
            if(snapshot.hasError){
              return Center(child: Text(snapshot.error!.toString()),);
            }
            var articlesResponse = snapshot.data;
            if(articlesResponse?.status=="error"){
              return Center(child: Text(articlesResponse?.message??""),);
            }
            var articles = articlesResponse?.articles??[];
            return ListView.separated(
                itemBuilder: (context, index) =>ArticleItem(articles[index]) ,
                separatorBuilder: (context, index) => SizedBox(height: 16,),
                itemCount: articles.length);

        },)*/;
  }
}
