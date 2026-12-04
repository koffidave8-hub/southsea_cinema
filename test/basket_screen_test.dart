import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/models/cart_item.dart';
import 'package:southsea_cinema/models/movies.dart';
import 'package:southsea_cinema/repositories/cart_repository.dart';
import 'package:southsea_cinema/views/basket_screen.dart';

void main() {
  final CartRepository cart = CartRepository.instance;

  setUp(cart.clear);

  testWidgets('shows basket items and clears after checkout',
      (WidgetTester tester) async {
    const movie = Movies(
      id: 'test_movie',
      name: 'Test Movie',
      description: 'Test',
      dateTime: 'Friday 16 Oct 2026',
      ticketPrice: 7.5,
      imagePath: 'assets/images/test.jpg',
    );
    cart.addItem(const CartItem(movie: movie, quantity: 2));

    await tester.pumpWidget(
      const MaterialApp(home: BasketScreen()),
    );

    expect(find.textContaining('Test Movie'), findsOneWidget);
    expect(find.text('Service Charge'), findsOneWidget);
    expect(find.text('£4.00'), findsOneWidget);
    expect(find.text('Total Due'), findsOneWidget);
    expect(find.text('£19.00'), findsOneWidget);

    await tester.tap(find.text('BUY TICKETS'));
    await tester.pump();

    expect(cart.getItems(), isEmpty);
    expect(find.text('Checkout complete'), findsOneWidget);
  });
}
