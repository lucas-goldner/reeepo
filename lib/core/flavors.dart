class FlavorConfig {
  FlavorConfig(this.flavor);
  final String flavor;
}

class Flavor {
  static FlavorConfig _config = Configs.dev;

  static void setEnvironment(String env) {
    switch (env) {
      case 'dev':
        _config = Configs.dev;
      case 'prod':
        _config = Configs.prod;
    }
  }

  static String get getCurrentEnvironment {
    return _config.flavor;
  }
}

class Configs {
  static final FlavorConfig dev = FlavorConfig('dev');
  static final FlavorConfig prod = FlavorConfig('prod');
}
