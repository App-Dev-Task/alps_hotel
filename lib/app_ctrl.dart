import 'dart:convert';

import 'package:alps_hotel_poc_1/models/book_model.dart';
import 'package:alps_hotel_poc_1/models/hotel_model.dart';
import 'package:flutter/services.dart';

final appCtrl = AppCtrl();

class AppCtrl {
  Future init() async {
    hotels =
        (jsonDecode(await rootBundle.loadString('assets/data/hotels.json'))
                as List)
            .map((e) => HotelModel.fromJson(e))
            .toList();
  }

  late List<HotelModel> hotels;

  List<BookModel> books = [];

  Future<Map> hotelDetails(int id) async =>
      jsonDecode(
            await rootBundle.loadString('assets/data/hotels_details.$id.json'),
          )
          as Map;
}
