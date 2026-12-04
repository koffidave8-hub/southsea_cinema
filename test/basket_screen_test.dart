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

    expect(find.text('Test Movie'), findsOneWidget);
    expect(find.textContaining('Subtotal'), findsOneWidget);
    expect(find.text('Total due: £16.50'), findsOneWidget);

    await tester.tap(find.text('CHECKOUT'));
    await tester.pump();

    expect(cart.getItems(), isEmpty);
    expect(find.text('Checkout complete'), findsOneWidget);
  });
}
