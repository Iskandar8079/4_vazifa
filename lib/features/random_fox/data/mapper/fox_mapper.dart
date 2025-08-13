import 'package:di_lesson/features/random_fox/data/models/random_fox_model.dart';
import 'package:di_lesson/features/random_fox/domain/entities/random_fox_entity.dart';

class FoxMapper {
  static RandomFoxEntity toEntity(RandomFoxModel model) =>
      RandomFoxEntity(image: model.image, link: model.link);
}
