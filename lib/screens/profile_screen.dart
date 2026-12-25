import 'package:flutter/material.dart';

import '../models/user_model.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';
import '../widgets/error_widget.dart';
import '../widgets/loading_widget.dart';
import 'login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late final Future<UserModel?> _user =
      FirestoreService().getUser(AuthService().currentUser!.uid);

  Future<void> _logout() async {
    await AuthService().logout();
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Column(
        children: [
          Expanded(
            child: FutureBuilder<UserModel?>(
              future: _user,
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return const LoadingWidget();
                }
                final user = snapshot.data;
                if (user == null) {
                  return const AppErrorWidget(
                      message: 'Could not load your profile.');
                }
                return ListView(
                  children: [
                    _info(Icons.person_outline, 'Name', user.name),
                    _info(Icons.phone_android, 'Phone', user.phone),
                    _info(Icons.mail_outline, 'Email', user.email),
                  ],
                );
              },
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: FilledButton(
                  onPressed: _logout, child: const Text('Logout')),
            ),
          ),
        ],
      ),
    );
  }

  Widget _info(IconData icon, String label, String value) => ListTile(
        leading: Icon(icon),
        title: Text(label),
        subtitle: Text(value),
      );
}
