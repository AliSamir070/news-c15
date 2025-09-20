import 'package:dartz/dartz.dart';

import '../data/model/SourcesResponse/Source.dart';


abstract class SourcesRepo{
  Future<Either<List<Source>,String>> FetchSources(String category);
}