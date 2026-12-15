import 'package:flutter/material.dart';
import 'films_page.dart';
import '../models/user.dart';
import 'login_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool _isAuthenticated = false;
  User? _currentUser;

  void _login(User user) {
    setState(() {
      _isAuthenticated = true;
      _currentUser = user;
    });
  }

  void _logout() {
    setState(() {
      _isAuthenticated = false;
      _currentUser = null;
    });
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Accueil'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            if (_isAuthenticated)
              UserAccountsDrawerHeader(
                accountName: Text(_currentUser!.name),
                accountEmail: Text(_currentUser!.email),
                currentAccountPicture: CircleAvatar(
                  child: Text(_currentUser!.getInitials()),
                ),
              )
            else
              const DrawerHeader(
                child: Text('Menu'),
              ),

            if (!_isAuthenticated)
              ListTile(
                leading: const Icon(Icons.login),
                title: const Text('Login'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => LoginPage(
                        onLogin: _login,
                      ),
                    ),
                  );
                },
              )
            else
              ListTile(
                leading: const Icon(Icons.logout),
                title: const Text('Logout'),
                onTap: _logout,
              ),
          ],
        ),
      ),
      body: _isAuthenticated
          ? const FilmsPage()
          : const Center(
        child: Text(
          'Bienvenue dans 212 MARLIX',
        ),
      ),
    );
  }
}