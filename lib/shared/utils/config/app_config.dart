import 'package:injectable/injectable.dart';

abstract class IConfig {
  late String baseUrl;
}

@Singleton(as: IConfig)
class AppConfig extends IConfig {
  AppConfig() {
    baseUrl = 'https://demo.app/api';
  }
}
