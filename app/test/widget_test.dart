import 'package:coralx/app.dart';
import 'package:coralx/state/shop_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('CoralX splash shows the wordmark and tagline', (tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => ShopState(),
        child: const CoralXApp(),
      ),
    );
    await tester.pump(const Duration(milliseconds: 350));

    expect(find.text('Coral'), findsWidgets);
    expect(
      find.text('ONE OCEAN. TEN ISLANDS. ONE MARKETPLACE.'),
      findsOneWidget,
    );
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
