import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/models/cart_item.dart';
import 'package:southsea_cinema/models/movie.dart';
import 'package:southsea_cinema/repositories/cart_repository.dart';
import 'package:southsea_cinema/views/basket_view.dart';

const Movie testMovie = Movie(
  id: 'test1',
  title: 'Test 1',
  synopsis: 'Test1',
  ageRating: 'Age1',
  screeningTime: 'Time1',
  price: 10.0,
  posterPath: 'path1',
);

void main() {
  setUp(() {
    CartRepository.instance.clear();
  });

  group('BasketView widget tests', () {
    testWidgets('shows an empty message when the basket has no items', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: BasketView()));

      expect(find.text('Your basket is empty'), findsOneWidget);
      expect(find.text('Checkout'), findsNothing);
    });

    testWidgets('shows items and removes one when delete is pressed', (
      WidgetTester tester,
    ) async {
      CartRepository.instance.addItem(
        const CartItem(movie: testMovie, quantity: 2),
      );

      await tester.pumpWidget(const MaterialApp(home: BasketView()));

      expect(find.text('Your basket'), findsOneWidget);
      expect(find.text('2 x Test 1'), findsOneWidget);
      expect(find.text('£20.00'), findsWidgets);
      expect(find.text('Checkout'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.delete_outline));
      await tester.pump();

      expect(find.text('Your basket is empty'), findsOneWidget);
      expect(CartRepository.instance.getItems(), isEmpty);
    });

    testWidgets('checkout clears the basket and shows a confirmation', (
      WidgetTester tester,
    ) async {
      CartRepository.instance.addItem(
        const CartItem(movie: testMovie, quantity: 1),
      );

      await tester.pumpWidget(const MaterialApp(home: BasketView()));

      await tester.tap(find.text('Checkout'));
      await tester.pump();

      expect(find.text('Thanks, your tickets are booked'), findsOneWidget);
      expect(CartRepository.instance.getItems(), isEmpty);
    });
  });
}
