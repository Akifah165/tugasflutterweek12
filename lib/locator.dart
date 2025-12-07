import 'package:get_it/get_it.dart';
import 'services/auth_service.dart';
import 'controllers/auth_controller.dart';
import 'controllers/counter_controller.dart';

final locator = GetIt.instance;

void setupLocator() {
  locator.registerLazySingleton<AuthService>(() => AuthService());

  locator.registerLazySingleton<AuthController>(
      () => AuthController(locator<AuthService>()));

  locator.registerLazySingleton<CounterController>(
      () => CounterController());
}
