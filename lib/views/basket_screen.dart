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
    final bool compactLayout = MediaQuery.sizeOf(context).width < 480;
    const int itemFlex = 2;
    final int detailsFlex = compactLayout ? 3 : 5;
    final int priceFlex = compactLayout ? 4 : 3;
    final double deleteButtonSize = compactLayout ? 48 : 64;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        toolbarHeight: 88,
        title: const Text(
          appTitle,
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
      drawer: const NavDrawer(),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      'MY ORDER',
                      style: TextStyle(
                        color: cinemaFontWhite,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 42),
                    Row(
                      children: [
                        Expanded(
                          flex: itemFlex,
                          child: Text(
                            'Item',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          flex: detailsFlex,
                          child: Text(
                            'Details',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          flex: priceFlex,
                          child: Text(
                            'Price',
                            textAlign: TextAlign.right,
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 32),
                    if (items.isEmpty)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 20),
                        child: Text('Your basket is empty.'),
                      )
                    else
                      for (var index = 0; index < items.length; index++)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 36),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                flex: itemFlex,
                                child: FittedBox(
                                  alignment: Alignment.centerLeft,
                                  fit: BoxFit.scaleDown,
                                  child: Text(
                                    '${items[index].quantity} Tickets',
                                    maxLines: 1,
                                    softWrap: false,
                                    style: const TextStyle(
                                      color: cinemaBrand,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                flex: detailsFlex,
                                child: Padding(
                                  padding: const EdgeInsets.only(right: 10),
                                  child: Text(
                                    '${items[index].quantity} Standard\n'
                                    '${items[index].movie.name}, '
                                    '${items[index].movie.dateTime}, '
                                    'Southsea Cinema Room',
                                    style: const TextStyle(
                                      fontSize: 18,
                                      height: 1.3,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                flex: priceFlex,
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Align(
                                        alignment: Alignment.topRight,
                                        child: FittedBox(
                                          fit: BoxFit.scaleDown,
                                          alignment: Alignment.centerRight,
                                          child: Text(
                                            '£${items[index].lineTotal.toStringAsFixed(2)}',
                                            maxLines: 1,
                                            softWrap: false,
                                            style: const TextStyle(
                                              fontSize: 18,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: compactLayout ? 8 : 12,
                                    ),
                                    SizedBox(
                                      width: deleteButtonSize,
                                      height: deleteButtonSize,
                                      child: IconButton(
                                        tooltip:
                                            'Remove ${items[index].movie.name}',
                                        style: IconButton.styleFrom(
                                          backgroundColor: cinemaBrand,
                                          foregroundColor: cinemaFontWhite,
                                          shape: const RoundedRectangleBorder(
                                            borderRadius: BorderRadius.zero,
                                          ),
                                        ),
                                        icon: const Icon(
                                          Icons.delete_outline,
                                          size: 30,
                                        ),
                                        onPressed: () {
                                          setState(() {
                                            _cart.removeItem(index);
                                            _message = '';
                                          });
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Service Charge',
                          style: TextStyle(fontSize: 18),
                        ),
                        Text(
                          '£${_cart.getDeliveryFee().toStringAsFixed(2)}',
                          style: const TextStyle(fontSize: 18),
                        ),
                      ],
                    ),
                    const SizedBox(height: 28),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Total Due',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '£${_cart.getTotalDue().toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    if (_message.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Text(_message),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 28),
            Row(
              children: [
                Expanded(
                  child: PrimaryButton(
                    label: 'UPDATE ORDER',
                    onPressed: () {
                      Navigator.of(context).popUntil((route) => route.isFirst);
                    },
                  ),
                ),
                const SizedBox(width: 24),
                Expanded(
                  child: PrimaryButton(
                    label: 'BUY TICKETS',
                    onPressed: items.isEmpty
                        ? () {}
                        : () {
                            setState(() {
                              _cart.clear();
                              _message = 'Checkout complete';
                            });
                          },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
