import 'package:flutter/material.dart';

import 'package:WinWin/core/core.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              DevCore.locator<SessionManager>().end();
            },
          ),
        ],
      ),
      body: const Center(child: Text('Your app starts here')),
    );
  }
}
