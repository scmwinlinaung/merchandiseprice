enum Flavor { prod, dev }

class AppConfig {
  String appName = "";
  String apiHttp = "";
  String apiWebsocket = "";
  Flavor flavor = Flavor.dev;
  int session = 0;

  static AppConfig shared = AppConfig.create();

  factory AppConfig.create(
      {String appName = "",
      String apiHttp = "",
      String apiWebsocket = "",
      Flavor flavor = Flavor.dev,
      int session = 600000}) {
    return shared = AppConfig(appName, apiHttp, apiWebsocket, flavor, session);
  }

  AppConfig(
      this.appName, this.apiHttp, this.apiWebsocket, this.flavor, this.session);
}
