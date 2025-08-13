import 'package:di_lesson/core/app/typedef/tydef.dart';

abstract class UsecaseWithParams<T, Params> {
  ResultFuture<T> call(Params params);
}

abstract class UsecaseWithoutParams<T> {
  ResultFuture<T> call();
}
