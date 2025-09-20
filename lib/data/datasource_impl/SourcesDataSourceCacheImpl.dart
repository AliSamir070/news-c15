import 'package:dartz/dartz.dart';
import 'package:news_c15/data/datasource/SourcesDataSource.dart';

import '../model/SourcesResponse/Source.dart';

class SourcesDataSourceCacheImpl extends SourcesDataSource{
  @override
  Future<Either<List<Source>,String>> FetchSources(String category) {
    // TODO: implement FetchSources
    throw UnimplementedError();
  }

}