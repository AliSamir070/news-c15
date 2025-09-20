import 'package:dartz/dartz.dart';

import '../model/SourcesResponse/Source.dart';

abstract class SourcesDataSource{
  Future<Either<List<Source>,String>> FetchSources(String category);
}

// interace : Abstract class without implementation of any function