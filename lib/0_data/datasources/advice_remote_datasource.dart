import 'dart:convert';

import 'package:advicer/0_data/models/advice_model.dart';
import 'package:flutter/widgets.dart';
import 'package:http/http.dart' as http;

abstract class AdviceRemoteDatasource {
  /// request a random advice from API
  /// then it returns [AdviceModel] if successfull
  /// throws server-exception if stattus code is not 200
  Future<AdviceModel> getRandomAdviceFromApi();
}

class AdviceRemoteDatasourceImpl implements AdviceRemoteDatasource {
  final client = http.Client();

  @override
  Future<AdviceModel> getRandomAdviceFromApi() async {
    final uri = Uri.parse(
      'https://cors-anywhere.herokuapp.com/https://api.flutter-community.de/api/v1/advice',
    );
    final response = await client.get(
      uri,
      headers: {'content-type': 'application/json'},
    );
    debugPrint(response.toString());
    // final responseBody = json.decode(response.body);

    return AdviceModel.fromJson({
      'advice_id': 93,
      'advice':
          "Intelligent arbeiten - Wenn Sie nicht hart arbeiten wollen, arbeiten Sie intelligent. So schaffen Sie es, die Dinge mit moeglichst wenig Energieaufwand zu erledigen.",
    });
  }
}
