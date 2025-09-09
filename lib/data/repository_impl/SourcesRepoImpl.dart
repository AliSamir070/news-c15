import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:news_c15/data/datasource/SourcesDataSource.dart';
import 'package:news_c15/data/datasource_impl/SourcesDataSourceImpl.dart';
import 'package:news_c15/model/SourcesResponse/Source.dart';
import 'package:news_c15/repository/SourcesRepo.dart';
@Injectable(as: SourcesRepo)
class SourcesRepoImpl extends SourcesRepo{
  SourcesDataSource apiImpl;
  @factoryMethod
  SourcesRepoImpl(this.apiImpl,);
  @override
  Future<Either<List<Source>, String>> FetchSources(String category) async{
   var response = await apiImpl.FetchSources(category);
   // check on internet
   // if internet on - get data from api
   // if internet off - get data from cache
   return response;
  }

}