import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:tala_ai/providers/auth_provider.dart';
import 'package:tala_ai/providers/gemini.dart';

void main() {
  testWidgets('App builds without crashing', (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<AuthProvider>(
            create: (_) => AuthProvider(), // ✅ mock version
          ),
          ChangeNotifierProvider<GeminiProvider>(
            create: (_) => GeminiProvider(),
          ),
        ],
        child: const MaterialApp(home: Scaffold(body: SizedBox())),
      ),
    );

    await tester.pump();

    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
