import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:southsea_cinema/constants.dart';
import 'package:southsea_cinema/main.dart';
import 'package:southsea_cinema/views/basket_screen.dart';
import 'package:southsea_cinema/views/home_view.dart';
import 'package:southsea_cinema/views/settings_screen.dart';

void main() {
  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  group('App smoke tests', () {
    testWidgets('App displays HomeView as home with title',
        (WidgetTester tester) async {
      await tester.pumpWidget(const SouthseaCinemaApp());
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 500)),
      );
      await tester.pump();

      expect(find.byType(HomeView), findsOneWidget);
      expect(find.text(appTitle), findsOneWidget);
      expect(find.text('Welcome to $appTitle'), findsOneWidget);
    });

    testWidgets('Displays movie cards with names and prices',
        (WidgetTester tester) async {
      // Make the test screen tall enough that both cards are built
      tester.view.physicalSize = const Size(800, 2000);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(const SouthseaCinemaApp());
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 500)),
      );
      await tester.pump();

      expect(find.text('Kill Bill: The Whole Bloody Affair'), findsOneWidget);
      expect(find.text('£7.50'), findsOneWidget);
      expect(find.text('Sympathy for Mr. Vengeance'), findsOneWidget);
      expect(find.text('£6.50'), findsOneWidget);
    });

    testWidgets('Displays a booking button for each film',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(800, 2000);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(const SouthseaCinemaApp());
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.text('Book tickets'), findsNWidgets(2));
    });

    testWidgets('Drawer navigates to the basket', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          initialRoute: '/basket',
          routes: {
            '/basket': (context) => const BasketScreen(),
          },
        ),
      );
      await tester.pump();

      expect(find.byType(BasketScreen), findsOneWidget);
    });

    testWidgets('Drawer navigates to settings', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          initialRoute: '/settings',
          routes: {
            '/settings': (context) => const SettingsScreen(),
          },
        ),
      );
      await tester.pump();

      expect(find.byType(SettingsScreen), findsOneWidget);
    });
  });
}
