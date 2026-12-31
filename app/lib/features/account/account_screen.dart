import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/brand_colors.dart';
import '../../state/shop_state.dart';
import 'auth_screen.dart';

/// Account tab: CoralX profile, basket summary and sign-out actions.
class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<ShopState>();
    final user = state.user;

    return Scaffold(
      backgroundColor: BrandColors.abyss,
      appBar: AppBar(title: const Text('Account')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      gradient: BrandColors.reefGradient,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        user.initials,
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w700,
                          fontSize: 20,
                          color: BrandColors.abyss,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user.name,
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w600,
                            fontSize: 18,
                            color: BrandColors.sand,
                          ),
                        ),
                        Text(
                          state.isSignedIn
                              ? user.email
                              : 'Browsing as guest',
                          style: const TextStyle(color: BrandColors.mist),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          if (!state.isSignedIn)
            FilledButton.icon(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const AuthScreen()),
              ),
              icon: const Icon(Icons.login_rounded, size: 18),
              label: const Text('Sign in to CoralX'),
            )
          else
            OutlinedButton.icon(
              onPressed: () async {
                await state.signOut();
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Signed out. Nandri!')),
                  );
                }
              },
              icon: const Icon(Icons.logout_rounded, size: 18),
              label: const Text('Sign out'),
            ),
          const SizedBox(height: 24),
          const Text(
            'YOUR BASKET',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
              fontSize: 11,
              letterSpacing: 2.2,
              color: BrandColors.turquoise,
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const Icon(
                    Icons.shopping_basket_rounded,
                    color: BrandColors.aqua,
                  ),
                  const SizedBox(width: 12),
                  Text(
                    '${state.cartCount} item${state.cartCount == 1 ? '' : 's'} · '
                    '₹${state.cartSubtotal.toStringAsFixed(0)}',
                    style: const TextStyle(color: BrandColors.sand),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'CORALX',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
              fontSize: 11,
              letterSpacing: 2.2,
              color: BrandColors.turquoise,
            ),
          ),
          const SizedBox(height: 12),
          const Card(
            child: Column(
              children: [
                _InfoTile(
                  icon: Icons.waves_rounded,
                  title: 'One Ocean. Ten Islands. One Marketplace.',
                  subtitle: 'coralx · com.coralx.app',
                ),
                Divider(height: 1),
                _InfoTile(
                  icon: Icons.cloud_done_rounded,
                  title: 'Firebase',
                  subtitle: 'coralx-lakshadweep',
                ),
                Divider(height: 1),
                _InfoTile(
                  icon: Icons.favorite_rounded,
                  title: 'Crafted for Lakshadweep',
                  subtitle: 'Version 1.0.0',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: BrandColors.turquoise),
      title: Text(
        title,
        style: const TextStyle(
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w600,
          color: BrandColors.sand,
        ),
      ),
      subtitle: Text(subtitle),
    );
  }
}
