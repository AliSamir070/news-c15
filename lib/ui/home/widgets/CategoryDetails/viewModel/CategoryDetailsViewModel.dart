import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_c15/core/remote/network/ApiManager.dart';

import '../../../../../model/SourcesResponse/Source.dart';

class CategoryDetailsViewModel extends Cubit<CategoryDetailsStates>{
  CategoryDetailsViewModel():super(Loading());

  getSources(String category)async{
    try{
      // handle logic of loading
      emit(Loading());
      var response = await ApiManager.getSources(category);
      if(response.status=="error"){
        // handle logic of server error
        emit(Error(response.message!));
      }else{
        // handle logic of success
        emit(Success(response.sources??[]));
      }
    }catch(e){
      emit(Error(e.toString()));
      // handle logic of exception error
    }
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
