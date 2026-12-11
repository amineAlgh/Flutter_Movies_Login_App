import 'package:flutter/material.dart';

import '../models/user.dart';
import 'login_page.dart';
import 'movie_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  User? _currentUser;

  @override
  Widget build(BuildContext context) {
    final user = _currentUser;
    final drawer = Drawer(
      child: Column(
        children: [
          if (user != null)
            UserAccountsDrawerHeader(
              accountName: Text(user.name),
              accountEmail: Text(user.email),
              currentAccountPicture: CircleAvatar(
                child: Text(user.getInitials()),
              ),
            )
          else
            const DrawerHeader(child: Text('MENU')),
          if (user != null)
            ListTile(
              title: const Text('Logout'),
              leading: const Icon(Icons.logout),
              onTap: () {
                Navigator.pop(context);
                setState(() => _currentUser = null);
              },
            )
          else
            ListTile(
              title: const Text('Login'),
              leading: const Icon(Icons.login),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (context) => Scaffold(
                      body: SafeArea(
                        child: SingleChildScrollView(
                          child: LoginPage(
                            onLogin: (User user) =>
                                setState(() => _currentUser = user),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
        ],
      ),
    );

    if (user != null) {
      return Theme(
        data: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.tealAccent,
            brightness: Brightness.dark,
          ),
        ),
        child: MoviesPage(drawer: drawer),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Center(child: Text('Bonjour sur notre application')),
      ),
      drawer: drawer,
    );
  }
}
