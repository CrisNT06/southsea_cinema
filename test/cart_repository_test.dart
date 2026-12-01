import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/models/cart_item.dart';
import 'package:southsea_cinema/models/movie.dart';
import 'package:southsea_cinema/repositories/cart_repository.dart';

const Movie testMovie1 = Movie(
  id: 'test1',
  title: 'Test 1',
  synopsis: 'Test1',
  ageRating: 'Age1',
  screeningTime: 'Time1',
  price: 10.0,
  posterPath: 'path1',
);

const Movie testMovie2 = Movie(
  id: 'test2',
  title: 'Test 2',
  synopsis: 'Test2',
  ageRating: 'Age2',
  screeningTime: 'Time2',
  price: 9.50,
  posterPath: 'path2',
);

void main() {
  setUp(() {
    CartRepository.instance.clear();
  });

  group('CartRepository tests', () {
    test('starts empty with zero totals', () {
      final CartRepository cart = CartRepository.instance;

      expect(cart.getItems(), isEmpty);
      expect(cart.getTotalTickets(), 0);
      expect(cart.getTotal(), 0.0);
    });

    test('adds items and calculates tickets and total', () {
      final CartRepository cart = CartRepository.instance;

      cart.addItem(const CartItem(movie: testMovie1, quantity: 2));
      cart.addItem(const CartItem(movie: testMovie2, quantity: 1));

      expect(cart.getItems().length, 2);
      expect(cart.getTotalTickets(), 3);
      expect(cart.getTotal(), 29.5);
    });

    test('removes an item by index', () {
      final CartRepository cart = CartRepository.instance;
      cart.addItem(const CartItem(movie: testMovie1, quantity: 1));

      cart.removeItem(0);

      expect(cart.getItems(), isEmpty);
      expect(cart.getTotal(), 0.0);
    });

    test('ignores an invalid index when removing', () {
      final CartRepository cart = CartRepository.instance;
      cart.addItem(const CartItem(movie: testMovie1, quantity: 1));

      cart.removeItem(5);

      expect(cart.getItems().length, 1);
    });

    test('clear empties the basket', () {
      final CartRepository cart = CartRepository.instance;
      cart.addItem(const CartItem(movie: testMovie1, quantity: 3));

      cart.clear();

      expect(cart.getItems(), isEmpty);
      expect(cart.getTotalTickets(), 0);
    });
  });
}
