import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:news_c15/core/remote/network/ApiManager.dart';
import 'package:news_c15/data/datasource/SourcesDataSource.dart';
import 'package:news_c15/data/datasource_impl/SourcesDataSourceImpl.dart';
import 'package:news_c15/data/repository_impl/SourcesRepoImpl.dart';
import 'package:news_c15/repository/SourcesRepo.dart';

import '../../../../../data/model/SourcesResponse/Source.dart';

@injectable
class CategoryDetailsViewModel extends Cubit<CategoryDetailsStates>{
  @factoryMethod
  CategoryDetailsViewModel(this.sourcesRepo):super(Loading()){
/*
    sourcesRepo = SourcesRepoImpl(SourcesDataSourceApiImpl(ApiManager.instance));
*/
    // DI ??
  }

   SourcesRepo sourcesRepo;
  getSources(String category)async{
    // handle logic of loading
    emit(Loading());
    var response = await sourcesRepo.FetchSources(category);
    response.fold(
            (sources){
              emit(Success(sources));
            }, (error){
              emit(Error(error));
    });
    /*if(response.status=="error"){
        // handle logic of server error
        emit(Error(response.message!));
      }else{
        // handle logic of success
        emit(Success(response.sources??[]));
      }*/
  }
}

abstract class CategoryDetailsStates{}
class Success extends CategoryDetailsStates{
  List<Source> sources;
  Success(this.sources);
}
class Error extends CategoryDetailsStates{
  String errorMessage;
  Error(this.errorMessage);
}

class Loading extends CategoryDetailsStates{

}
