import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/brand_colors.dart';
import '../../core/firebase_bootstrap.dart';
import '../../data/mock_data.dart';
import '../../data/repositories/order_repository.dart';
import '../../state/shop_state.dart';
import '../../widgets/brand_widgets.dart';

/// Checkout form. Places the order through [OrderRepository] — Firestore
/// `orders` when Firebase is configured, local demo order otherwise.
class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _address = TextEditingController();
  String _island = MockData.islands.first;
  bool _placing = false;
  String? _orderId;

  @override
  void initState() {
    super.initState();
    final user = context.read<ShopState>().user;
    _name.text = user.name == 'Island Guest' ? '' : user.name;
  }

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _address.dispose();
    super.dispose();
  }

  Future<void> _placeOrder() async {
    if (!_formKey.currentState!.validate()) return;
    final state = context.read<ShopState>();
    setState(() => _placing = true);
    try {
      final order = await OrderRepository().placeOrder(
        items: state.cartItems,
        total: state.cartTotal,
        name: _name.text.trim(),
        island: _island,
        address: _address.text.trim(),
        userId: state.isSignedIn ? state.user.uid : null,
      );
      state.clearCart();
      if (!mounted) return;
      setState(() {
        _placing = false;
        _orderId = order.id;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _placing = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not place the order: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<ShopState>();

    return Scaffold(
      backgroundColor: BrandColors.abyss,
      appBar: AppBar(title: const Text('Checkout')),
      body: _orderId != null
          ? _OrderSuccess(orderId: _orderId!, island: _island)
          : Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
                children: [
                  const Text(
                    'DELIVERY DETAILS',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                      fontSize: 11,
                      letterSpacing: 2.2,
                      color: BrandColors.turquoise,
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _name,
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(
                      labelText: 'Full name',
                      prefixIcon: Icon(Icons.person_outline_rounded),
                    ),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Required' : null,
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _phone,
                    keyboardType: TextInputType.phone,
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(
                      labelText: 'Phone / WhatsApp',
                      prefixIcon: Icon(Icons.phone_outlined),
                    ),
                    validator: (v) =>
                        (v == null || v.trim().length < 10)
                            ? 'Enter a valid phone number'
                            : null,
                  ),
                  const SizedBox(height: 14),
                  DropdownButtonFormField<String>(
                    value: _island,
                    dropdownColor: BrandColors.deepOcean,
                    decoration: const InputDecoration(
                      labelText: 'Deliver to island',
                      prefixIcon: Icon(Icons.location_on_rounded),
                    ),
                    items: MockData.islands
                        .map(
                          (island) => DropdownMenuItem(
                            value: island,
                            child: Text(island),
                          ),
                        )
                        .toList(),
                    onChanged: (v) => setState(() => _island = v ?? _island),
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _address,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'Address / landmark',
                      alignLabelWithHint: true,
                      prefixIcon: Icon(Icons.home_outlined),
                    ),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Required' : null,
                  ),
                  const SizedBox(height: 26),
                  const Text(
                    'ORDER SUMMARY',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                      fontSize: 11,
                      letterSpacing: 2.2,
                      color: BrandColors.turquoise,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...state.cartItems.map(
                    (item) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              '${item.product.name} × ${item.quantity}',
                              style: const TextStyle(color: BrandColors.sand),
                            ),
                          ),
                          Text(
                            '₹${item.lineTotal.toStringAsFixed(0)}',
                            style: const TextStyle(color: BrandColors.mist),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Divider(height: 28),
                  Row(
                    children: [
                      const Text('Delivery'),
                      const Spacer(),
                      Text(
                        state.deliveryFee == 0
                            ? 'Free'
                            : '₹${state.deliveryFee.toStringAsFixed(0)}',
                        style: const TextStyle(color: BrandColors.mist),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Text(
                        'Total',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w700,
                          color: BrandColors.sand,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        '₹${state.cartTotal.toStringAsFixed(0)}',
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w700,
                          fontSize: 18,
                          color: BrandColors.sand,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  ReefButton(
                    label: _placing
                        ? 'Placing order…'
                        : 'Place order · ₹${state.cartTotal.toStringAsFixed(0)}',
                    icon: Icons.check_rounded,
                    onPressed: _placing ? null : _placeOrder,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    FirebaseBootstrap.isReady
                        ? 'Order will be saved to Firestore (coralx-lakshadweep).'
                        : 'Demo mode: the order stays on this device until '
                            'Firebase is configured.',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: BrandColors.mist,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}

class _OrderSuccess extends StatelessWidget {
  const _OrderSuccess({required this.orderId, required this.island});

  final String orderId;
  final String island;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 84,
              height: 84,
              decoration: BoxDecoration(
                gradient: BrandColors.waveGradient,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_rounded,
                size: 44,
                color: BrandColors.abyss,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Order placed',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w700,
                fontSize: 24,
                color: BrandColors.sand,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Order $orderId is being packed for $island.\n'
              'One Ocean. Ten Islands. One Marketplace.',
              textAlign: TextAlign.center,
              style: const TextStyle(color: BrandColors.mist, height: 1.5),
            ),
            const SizedBox(height: 26),
            ReefButton(
              label: 'Back to shop',
              icon: Icons.waves_rounded,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        ),
      ),
    );
  }
}
