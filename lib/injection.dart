import 'dart:io';

import 'package:advicer/0_data/datasources/advice_remote_datasource.dart';
import 'package:advicer/0_data/repositories/advice_repo_impl.dart';
import 'package:advicer/1_domain/repositories/advice_repo.dart';
import 'package:advicer/1_domain/usescases/advice_usescases.dart';
import 'package:advicer/2_application/pages/advice/cubit/advicer_cubit.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:http/io_client.dart';

final sl = GetIt.I; //sl = Service Locator

Future<void> init() async {
  //! Application Layer
  //Factory every time a new/fress instance of that class
  sl.registerFactory(() => AdvicerCubit(adviceUseCases: sl()));

  //! Domain Layer
  sl.registerFactory(() => AdviceUseCases(adviceRepo: sl()));

  //! Data Layer
  sl.registerFactory<AdviceRepo>(
    () => AdviceRepoImpl(adviceRemoteDatasource: sl()),
  );
  sl.registerFactory<AdviceRemoteDatasource>(
    () => AdviceRemoteDatasourceImpl(client: sl()),
  );

  //! Externs
  sl.registerFactory(() => getInsecureClient());
}

http.Client getInsecureClient() {
  final ioClient = HttpClient()
    ..badCertificateCallback = (X509Certificate cert, String host, int port) =>
        true;
  return IOClient(ioClient);
}
