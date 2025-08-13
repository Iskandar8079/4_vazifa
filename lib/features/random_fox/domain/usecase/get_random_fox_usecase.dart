import 'package:di_lesson/core/app/typedef/tydef.dart';
import 'package:di_lesson/core/app/usecases/usecases.dart';
import 'package:di_lesson/features/random_fox/domain/entities/random_fox_entity.dart';
import 'package:di_lesson/features/random_fox/domain/repos/random_fox_repo.dart';

class GetRandomFoxUsecase extends UsecaseWithoutParams<RandomFoxEntity> {
  final RandomFoxRepo randomFoxRepo;

  GetRandomFoxUsecase({required this.randomFoxRepo});

  @override
  ResultFuture<RandomFoxEntity> call() async {
    return await randomFoxRepo.getRandomFox();
  }
}
