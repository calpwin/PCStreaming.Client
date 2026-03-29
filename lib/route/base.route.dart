import 'package:flutter/material.dart';
import 'package:pcstreaming_client/route/edit_computers.route.dart';
import 'package:pcstreaming_client/route/show_computers.route.dart';
import 'package:pcstreaming_client/route/stream.route.dart';

class BaseRouteWidget extends StatefulWidget {
  final Widget? child;

  const BaseRouteWidget({super.key, this.child});

  @override
  State<BaseRouteWidget> createState() => BaseRouteState();
}

class BaseRouteState extends State<BaseRouteWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text("User chat"),
      ),
      drawer: Drawer(
        width: 200,
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                'User info',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Streams'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ShowComputersRouteWidget()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Edit computers'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => EditComputersRouteWidget(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
      body: widget.child,
    );
  }
}
