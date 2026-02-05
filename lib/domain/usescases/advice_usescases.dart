import 'dart:math';

import 'package:advicer/domain/entities/advice_entity.dart';

class AdviceUseCases {
  Future<AdviceEntity?> getAdvice() async {
    //Call a repository (API, cache) tog et data (or failure)
    //Proceed with business logic (manipulate data)
    String? response;
    await Future.delayed(Duration(seconds: 3), () {
      List<String?> options = [
        'Positivity is a treasure that enriches your life.',
        null,
      ];
      response = options[Random().nextInt(2)];
    });
    return response != null ? AdviceEntity(advice: response!, id: 1) : null;
  }
}
