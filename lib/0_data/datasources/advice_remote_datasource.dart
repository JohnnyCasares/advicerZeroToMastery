import 'dart:convert';
import 'dart:io';

import 'package:advicer/0_data/exceptions/exceptions.dart';
import 'package:advicer/0_data/models/advice_model.dart';
import 'package:http/http.dart' as http;
import 'package:http/io_client.dart';

abstract class AdviceRemoteDatasource {
  /// request a random advice from API
  /// then it returns [AdviceModel] if successfull
  /// throws server-exception if stattus code is not 200
  Future<AdviceModel> getRandomAdviceFromApi();
}

class AdviceRemoteDatasourceImpl implements AdviceRemoteDatasource {
  late final client = getInsecureClient();
  @override
  Future<AdviceModel> getRandomAdviceFromApi() async {
    final apiUrl = "https://api.flutter-community.de/api/v1/advice";

    final response = await client.get(
      Uri.parse(apiUrl),
      headers: {'content-type': 'application/json'},
    );
    if (response.statusCode != 200) {
      throw ServerException();
    } else {
      final responseBody = json.decode(response.body);
      return AdviceModel.fromJson(responseBody);
    }
  }

  http.Client getInsecureClient() {
    final ioClient = HttpClient()
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
    return IOClient(ioClient);
  }
}
