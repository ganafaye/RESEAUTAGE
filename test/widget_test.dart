import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reseautage/app.dart';

void main() {
  testWidgets('Le splash RESEAUTAGE s’affiche au démarrage',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: ReseautageApp()),
    );
    await tester.pump();

    expect(find.text('RESEAUTAGE'), findsOneWidget);
    expect(find.text('Chaque rencontre compte.'), findsOneWidget);

    // Laisser le Timer du splash s'écouler pour éviter les warnings
    await tester.pump(const Duration(seconds: 2));
  });
}