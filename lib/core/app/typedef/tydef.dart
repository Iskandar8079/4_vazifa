import 'package:dartz/dartz.dart';
import 'package:di_lesson/core/app/exception/app_exception.dart';

typedef ResultFuture<T> = Future<Either<ServerException, T>>;

typedef DataMap = Map<String, dynamic>;

typedef ListDataMap = List<DataMap>;
