//import 'package:first_project/W8-PRACTICE/EX-1-Handle%20Tabs%20with%20conditions/tabs_final.dart';
import 'package:flutter/material.dart';

class GreenScreen extends StatelessWidget {
  const GreenScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.green,
      child: Center(child: Text("Green Screen")),
    );
  }
}

class RedScreen extends StatelessWidget {
  const RedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.red,
      child: Center(child: Text("Red Screen")),
    );
  }
}

class BlueScreen extends StatelessWidget {
  const BlueScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.blue,
      child: Center(child: Text("Blue Screen")),
    );
  }
}

enum AppTabs { red, green, blue }

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  AppTabs click = AppTabs.red;
  Widget get content {
    if (click == AppTabs.red) {
      return RedScreen();
    } else if (click == AppTabs.blue) {
      return BlueScreen();
    } else if (click == AppTabs.green) {
      return GreenScreen();
    } else {
      return RedScreen();
    }
  }

  // Widget get content {=
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Tabs navigation")),
      body: content,
      bottomNavigationBar: BottomAppBar(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: <Widget>[
            IconButton(
              icon: const Icon(Icons.home, color: Colors.red),
              onPressed: () {
                setState(() {
                  click = AppTabs.red;
                });
              },
            ),
            IconButton(
              icon: const Icon(Icons.home, color: Colors.blue),
              onPressed: () {
                setState(() {
                  click = AppTabs.blue;
                });
              },
            ),
            IconButton(
              icon: const Icon(Icons.home, color: Colors.green),
              onPressed: () {
                setState(() {
                  click = AppTabs.green;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}

void main() {
  runApp(MaterialApp(debugShowCheckedModeBanner: false, home: App()));
}
