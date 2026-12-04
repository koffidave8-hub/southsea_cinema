import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/models/cart_item.dart';
import 'package:southsea_cinema/models/movies.dart';
import 'package:southsea_cinema/repositories/cart_repository.dart';

void main() {
  group('CartRepository tests', () {
    final CartRepository repository = CartRepository.instance;
    const Movies movie = Movies(
      id: 'test_movie',
      name: 'Test Movie',
      description: 'A test movie',
      dateTime: 'Friday 16 Oct 2026, 15:00',
      ticketPrice: 7.5,
      imagePath: 'assets/images/test.jpg',
    );

    setUp(() {
      repository.clear();
    });

    test('calculates item count, subtotal, fee, and total due', () {
      repository.addItem(const CartItem(movie: movie, quantity: 2));
      repository.addItem(const CartItem(movie: movie, quantity: 1));

      expect(repository.getTotalItems(), 3);
      expect(repository.totalItemCount, 3);
      expect(repository.getSubtotal(), 22.5);
      expect(repository.getDeliveryFee(), 4.0);
      expect(repository.getTotalDue(), 26.5);
    });

    test('returns an unmodifiable item list and safely removes by index', () {
      repository.addItem(const CartItem(movie: movie, quantity: 1));

      final List<CartItem> items = repository.getItems();
      expect(() => items.clear(), throwsUnsupportedError);

      repository.removeItem(-1);
      repository.removeItem(1);
      expect(repository.getItems(), hasLength(1));

      repository.removeItem(0);
      expect(repository.getItems(), isEmpty);
      expect(repository.getDeliveryFee(), 0.0);
    });
  });
}
