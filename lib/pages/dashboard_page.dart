import 'package:flutter/material.dart';
import '../locator.dart';
import '../controllers/auth_controller.dart';
import '../controllers/counter_controller.dart';
import '../widgets/counter_stream_widget.dart';
import 'profile_page.dart';
import 'package:provider/provider.dart';


class DashboardPage extends StatelessWidget {
  final auth = locator<AuthController>();
  final counterCtrl = locator<CounterController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Dashboard - ${auth.user}"),
        actions: [
          IconButton(
              icon: Icon(Icons.person),
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => ProfilePage()));
              }),
          IconButton(icon: Icon(Icons.logout), onPressed: () {
            auth.logout();
            Navigator.pop(context);
          })
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Counter Stream (Broadcast):"),
            CounterStreamWidget(),
            SizedBox(height: 35),
            Text("Counter Persistent (ChangeNotifier):"),
            SizedBox(height: 10),

            // Reactive UI
           Consumer<CounterController>(
  builder: (_, counter, __) => Text(
    counter.counter.toString(),
    style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
  ),
),


            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => counterCtrl.increment(),
              child: Text("Tambah Counter"),
            ),
          ],
        ),
      ),
    );
  }
}
