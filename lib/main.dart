import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'locator.dart';
import 'controllers/auth_controller.dart';
import 'controllers/counter_controller.dart';
import 'pages/login_page.dart';

void main() {
  setupLocator();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: locator<AuthController>()),
        ChangeNotifierProvider.value(value: locator<CounterController>()),
      ],
      child: MaterialApp(
        title: 'DI & Reactive Lab',
        home: LoginPage(),
      ),
    );
  }
}
