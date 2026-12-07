import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/spacing.dart';
import '../../app/theme.dart';
import '../widgets/calm_background.dart';
import '../widgets/primary_button.dart';
import '../widgets/screen_body.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  String? _validateEmail(String? v) {
    final t = (v ?? '').trim();
    if (t.isEmpty) return 'Please enter your email';
    if (!t.contains('@')) return 'Email must contain @';
    return null;
  }

  String? _validatePassword(String? v) {
    if (v == null || v.length < 6) return 'Password must be at least 6 characters';
    return null;
  }

  // Still fake: no real login yet.
  void _login() {
    if (!_formKey.currentState!.validate()) return;
    context.go('/home');
  }

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text('Login'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.go('/welcome'),
        ),
      ),
      body: CalmBackground(
        child: ScreenBody(
          child: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.all(Gap.l),
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    gradient: brandGradient(s),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                          color: s.primary.withAlpha(70),
                          blurRadius: 18,
                          offset: const Offset(0, 8)),
                    ],
                  ),
                  child: Icon(Icons.school_rounded, color: s.onPrimary, size: 34),
                ),
                const SizedBox(height: Gap.m),
                Text('Welcome back',
                    style: text.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
                const SizedBox(height: Gap.s),
                Text('Log in to continue your plan.',
                    style: text.bodyLarge?.copyWith(color: s.onSurfaceVariant)),
                const SizedBox(height: Gap.l),
                TextFormField(
                  controller: _email,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  decoration: appField(context,
                      label: 'Email', icon: Icons.email_outlined),
                  validator: _validateEmail,
                ),
                const SizedBox(height: Gap.m),
                TextFormField(
                  controller: _password,
                  obscureText: true,
                  textInputAction: TextInputAction.done,
                  onFieldSubmitted: (_) => _login(),
                  decoration: appField(context,
                      label: 'Password', icon: Icons.lock_outline),
                  validator: _validatePassword,
                ),
                const SizedBox(height: Gap.l),
                PrimaryButton(label: 'Login', onPressed: _login),
                const SizedBox(height: Gap.s),
                TextButton(
                  onPressed: () => context.go('/signup'),
                  child: const Text("Don't have an account? Sign up"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
