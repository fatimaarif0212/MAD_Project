import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/spacing.dart';
import '../../app/theme.dart';
import '../widgets/calm_background.dart';
import '../widgets/primary_button.dart';
import '../widgets/screen_body.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  // Still fake: no real account yet.
  void _create() {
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
        title: const Text('Sign up'),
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
                  child: Icon(Icons.auto_awesome_rounded,
                      color: s.onPrimary, size: 32),
                ),
                const SizedBox(height: Gap.m),
                Text('Create your account',
                    style: text.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
                const SizedBox(height: Gap.s),
                Text('Start planning smarter, stress-free.',
                    style: text.bodyLarge?.copyWith(color: s.onSurfaceVariant)),
                const SizedBox(height: Gap.l),
                TextFormField(
                  controller: _name,
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                  decoration: appField(context,
                      label: 'Full name', icon: Icons.person_outline),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'Please enter your name'
                      : null,
                ),
                const SizedBox(height: Gap.m),
                TextFormField(
                  controller: _email,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  decoration: appField(context,
                      label: 'Email', icon: Icons.email_outlined),
                  validator: (v) {
                    final t = (v ?? '').trim();
                    if (t.isEmpty) return 'Please enter your email';
                    if (!t.contains('@')) return 'Email must contain @';
                    return null;
                  },
                ),
                const SizedBox(height: Gap.m),
                TextFormField(
                  controller: _password,
                  obscureText: true,
                  textInputAction: TextInputAction.next,
                  decoration: appField(context,
                      label: 'Password', icon: Icons.lock_outline),
                  validator: (v) => (v == null || v.length < 6)
                      ? 'Password must be at least 6 characters'
                      : null,
                ),
                const SizedBox(height: Gap.m),
                TextFormField(
                  controller: _confirm,
                  obscureText: true,
                  textInputAction: TextInputAction.done,
                  onFieldSubmitted: (_) => _create(),
                  decoration: appField(context,
                      label: 'Confirm password', icon: Icons.lock_outline),
                  validator: (v) =>
                      v != _password.text ? 'Passwords do not match' : null,
                ),
                const SizedBox(height: Gap.l),
                PrimaryButton(label: 'Create account', onPressed: _create),
                const SizedBox(height: Gap.s),
                TextButton(
                  onPressed: () => context.go('/login'),
                  child: const Text('Already have an account? Login'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
