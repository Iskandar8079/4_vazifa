import 'package:dartz/dartz.dart';
import 'package:di_lesson/core/app/exception/app_exception.dart';
import 'package:di_lesson/core/app/typedef/tydef.dart';
import 'package:di_lesson/features/random_fox/data/mapper/fox_mapper.dart';
import 'package:di_lesson/features/random_fox/data/sourse/random_fox_remote_datasource.dart';
import 'package:di_lesson/features/random_fox/domain/entities/random_fox_entity.dart';
import 'package:di_lesson/features/random_fox/domain/repos/random_fox_repo.dart';

class RandomFoxRepoImpl implements RandomFoxRepo {
  final RandomFoxRemoteDatasource randomFoxRemoteDatasource;

  RandomFoxRepoImpl({required this.randomFoxRemoteDatasource});
  @override
  ResultFuture<RandomFoxEntity> getRandomFox() async {
    try {
      final result = await randomFoxRemoteDatasource.getRandomFox();
      return Right(FoxMapper.toEntity(result));
    } on ServerException catch (e) {
      return Left(e);
    }
  }
}
