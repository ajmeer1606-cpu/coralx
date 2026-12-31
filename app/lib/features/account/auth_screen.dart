import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/brand_colors.dart';
import '../../core/firebase_bootstrap.dart';
import '../../state/shop_state.dart';
import '../../widgets/brand_widgets.dart';

/// Email sign-in / registration for CoralX.
///
/// Backed by Firebase Auth once the coralx-lakshadweep project is configured;
/// in demo mode it creates a local profile so the flow can be tried offline.
class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _isRegister = false;
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    final state = context.read<ShopState>();
    try {
      if (_isRegister) {
        await state.register(
          _name.text.trim(),
          _email.text.trim(),
          _password.text,
        );
      } else {
        await state.signIn(_email.text.trim(), _password.text);
      }
      if (mounted) Navigator.of(context).pop();
    } on FirebaseAuthException catch (e) {
      setState(() => _error = e.message ?? 'Authentication failed.');
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: BrandColors.abyss,
      appBar: AppBar(title: const Text('Welcome to CoralX')),
      body: OceanBackdrop(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
            children: [
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(28),
                  child: Image.asset(
                    'assets/branding/app-icon.png',
                    width: 88,
                    height: 88,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const CoralXWordmark(
                fontSize: 28,
                showTagline: true,
                alignment: CrossAxisAlignment.center,
              ),
              const SizedBox(height: 36),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    if (_isRegister) ...[
                      TextFormField(
                        controller: _name,
                        textInputAction: TextInputAction.next,
                        decoration: const InputDecoration(
                          labelText: 'Full name',
                          prefixIcon: Icon(Icons.person_outline_rounded),
                        ),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'Required'
                            : null,
                      ),
                      const SizedBox(height: 14),
                    ],
                    TextFormField(
                      controller: _email,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        labelText: 'Email',
                        prefixIcon: Icon(Icons.mail_outline_rounded),
                      ),
                      validator: (v) => (v == null || !v.contains('@'))
                          ? 'Enter a valid email'
                          : null,
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _password,
                      obscureText: true,
                      textInputAction: TextInputAction.done,
                      decoration: const InputDecoration(
                        labelText: 'Password',
                        prefixIcon: Icon(Icons.lock_outline_rounded),
                      ),
                      validator: (v) => (v == null || v.length < 6)
                          ? 'At least 6 characters'
                          : null,
                    ),
                  ],
                ),
              ),
              if (_error != null) ...[
                const SizedBox(height: 16),
                Text(
                  _error!,
                  style: const TextStyle(color: BrandColors.coralLight),
                ),
              ],
              const SizedBox(height: 24),
              ReefButton(
                label: _busy
                    ? 'Please wait…'
                    : (_isRegister ? 'Create account' : 'Sign in'),
                icon: Icons.arrow_forward_rounded,
                onPressed: _busy ? null : _submit,
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () => setState(() => _isRegister = !_isRegister),
                child: Text(
                  _isRegister
                      ? 'Already on CoralX? Sign in'
                      : 'New to CoralX? Create an account',
                ),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Continue as guest'),
              ),
              const SizedBox(height: 10),
              Text(
                FirebaseBootstrap.isReady
                    ? 'Secured by Firebase Auth · coralx-lakshadweep'
                    : 'Demo mode — accounts are stored locally until Firebase is configured.',
                textAlign: TextAlign.center,
                style: const TextStyle(color: BrandColors.mist, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
