import 'package:flutter/material.dart';
import 'package:southsea_cinema/constants.dart';
import 'package:southsea_cinema/models/cart_item.dart';
import 'package:southsea_cinema/repositories/cart_repository.dart';
import 'package:southsea_cinema/widgets/nav_drawer.dart';
import 'package:southsea_cinema/widgets/primary_button.dart';

class BasketScreen extends StatefulWidget {
  const BasketScreen({super.key});

  @override
  State<BasketScreen> createState() => _BasketScreenState();
}

class _BasketScreenState extends State<BasketScreen> {
  final CartRepository _cart = CartRepository.instance;
  String _message = '';

  @override
  Widget build(BuildContext context) {
    final List<CartItem> items = _cart.getItems();
    return Scaffold(
      appBar: AppBar(title: const Text(appTitle)),
      drawer: const NavDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'My Basket',
                style: TextStyle(
                  color: cinemaFontWhite,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              if (items.isEmpty)
                const Text('Your basket is empty.')
              else
                for (var index = 0; index < items.length; index++)
                  Card(
                    color: cinemaSurface,
                    child: ListTile(
                      title: Text(
                        items[index].movie.name,
                        style: const TextStyle(color: cinemaFontWhite),
                      ),
                      subtitle: Text(
                        '${items[index].quantity} ticket(s) - '
                        '${items[index].movie.formattedPrice} each',
                        style: const TextStyle(color: cinemaFontMuted),
                      ),
                      trailing: IconButton(
                        tooltip: 'Remove ${items[index].movie.name}',
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () {
                          setState(() {
                            _cart.removeItem(index);
                            _message = '';
                          });
                        },
                      ),
                    ),
                  ),
              const SizedBox(height: 16),
              Text(
                'Subtotal: £${_cart.getSubtotal().toStringAsFixed(2)}',
              ),
              Text(
                'Booking fee: £${_cart.getDeliveryFee().toStringAsFixed(2)}',
              ),
              Text(
                'Total due: £${_cart.getTotalDue().toStringAsFixed(2)}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              PrimaryButton(
                label: 'CHECKOUT',
                onPressed: items.isEmpty
                    ? () {}
                    : () {
                        setState(() {
                          _cart.clear();
                          _message = 'Checkout complete';
                        });
                      },
              ),
              const SizedBox(height: 12),
              Text(_message),
            ],
          ),
        ),
      ),
    );
  }
}