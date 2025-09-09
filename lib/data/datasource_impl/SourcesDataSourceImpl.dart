import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:news_c15/core/remote/network/ApiManager.dart';
import 'package:news_c15/data/datasource/SourcesDataSource.dart';
import 'package:news_c15/model/SourcesResponse/Source.dart';
@Injectable(as: SourcesDataSource)
class SourcesDataSourceApiImpl extends SourcesDataSource{
  ApiManager apiManager;
  @factoryMethod
  SourcesDataSourceApiImpl(this.apiManager); // constructor injection
  @override
  Future<Either<List<Source>,String>> FetchSources(String category) async{
   // get sources from api
    try{
      var response = await apiManager.getSources(category);
      if(response.status=="error"){
        return Right(response.message!);
      }else{
        return Left(response.sources??[]);
      }
    }catch(e){
      return Right(e.toString());
      print(e.toString());
    }
  }

}