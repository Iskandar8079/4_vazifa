import 'package:flutter/material.dart';

import 'package:di_lesson/features/random_fox/domain/entities/random_fox_entity.dart';
import 'package:di_lesson/features/random_fox/domain/usecase/get_random_fox_usecase.dart';

class FoxProvider extends ChangeNotifier {
  bool isLoading = false;
  RandomFoxEntity? fox;
  String? errorMassage;
  GetRandomFoxUsecase randomFoxUsecase;

  FoxProvider({required this.randomFoxUsecase});

  Future<void> getRandomFox() async {
    errorMassage = null;
    notifyListeners();
    isLoading = true;

    final result = await randomFoxUsecase();
    result.fold(
      (l) {
        errorMassage = l.message;
        notifyListeners();
      },
      (foxData) {
        fox = foxData;
        notifyListeners();
      },
    );
    isLoading = false;
    notifyListeners();
  }
}
