import 'package:alps_hotel_poc_1/sceens/book_screen.dart';

class BookModel {
  final String name;
  final String date;
  final int adult;
  final int child;
  final int room;
  final BookType type;
  final Pay pay;
  final int price;

  BookModel({
    required this.name,
    required this.date,
    required this.adult,
    required this.child,
    required this.room,
    required this.type,
    required this.pay,
    required this.price,
  });
}
