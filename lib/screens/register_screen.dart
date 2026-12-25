import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/user_model.dart';
import '../providers/auth_provider.dart';
import 'home_screen.dart';
import 'login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final auth = context.read<AuthProvider>();
    final user = UserModel(
      name: _name.text.trim(),
      phone: _phone.text.trim(),
      email: _email.text.trim(),
    );
    final ok = await auth.register(user, _password.text);
    if (!mounted) return;
    if (ok) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
            (_) => false,
      );
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(auth.error!)));
    }
  }

  Widget _field(
      TextEditingController controller,
      String hint,
      IconData icon,
      String? Function(String?) validator, {
        TextInputType? type,
        bool hidden = false,
      }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        keyboardType: type,
        obscureText: hidden,
        decoration: InputDecoration(hintText: hint, prefixIcon: Icon(icon)),
        validator: validator,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final loading = context.watch<AuthProvider>().isLoading;
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const AuthHeader(
                    title: 'Create account', subtitle: 'Join Movie Browser'),
                _field(_name, 'Name', Icons.person_outline,
                        (v) => v!.trim().isEmpty ? 'Enter your name' : null),
                _field(
                  _phone,
                  'Phone',
                  Icons.phone_android,
                      (v) => RegExp(r'^\+?[0-9]{8,15}$').hasMatch(v!.trim())
                      ? null
                      : 'Enter a valid phone number',
                  type: TextInputType.phone,
                ),
                _field(
                  _email,
                  'Email',
                  Icons.mail_outline,
                      (v) => v!.contains('@') ? null : 'Enter a valid email',
                  type: TextInputType.emailAddress,
                ),
                _field(
                  _password,
                  'Password',
                  Icons.lock_outline,
                      (v) => v!.length >= 6 ? null : 'At least 6 characters',
                  hidden: true,
                ),
                FilledButton(
                  onPressed: loading ? null : _submit,
                  child: loading
                      ? const CircularProgressIndicator()
                      : const Text('Sign up'),
                ),
                TextButton(
                  onPressed: loading ? null : () => Navigator.pop(context),
                  child: const Text('I already have an account'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}