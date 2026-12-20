import 'package:get_it/get_it.dart';

extension RegisterIfAbsentExtension on GetIt {
  void registerLazySingletonIfAbsent<T extends Object>(
    FactoryFunc<T> factoryFunc,
  ) {
    if (!isRegistered<T>()) {
      registerLazySingleton<T>(factoryFunc);
    }
  }

  void registerFactoryIfAbsent<T extends Object>(FactoryFunc<T> factoryFunc) {
    if (!isRegistered<T>()) {
      registerFactory<T>(factoryFunc);
    }
  }
}
