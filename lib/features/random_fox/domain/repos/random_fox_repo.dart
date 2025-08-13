import 'package:di_lesson/core/app/typedef/tydef.dart';
import 'package:di_lesson/features/random_fox/domain/entities/random_fox_entity.dart';

abstract class RandomFoxRepo {
  ResultFuture<RandomFoxEntity> getRandomFox();
}
