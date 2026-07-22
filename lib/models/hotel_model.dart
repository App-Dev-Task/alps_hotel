class HotelModel {
  final int hotel_id;
  final String hotel_name;
  final double hotel_rating;
  final double hotel_to_ski_distance;
  final String hotel_cover_image;

  HotelModel({
    required this.hotel_id,
    required this.hotel_name,
    required this.hotel_rating,
    required this.hotel_to_ski_distance,
    required this.hotel_cover_image,
  });

  factory HotelModel.fromJson(Map json) => HotelModel(
    hotel_id: json['hotel_id'],
    hotel_name: json['hotel_name'],
    hotel_rating: json['hotel_rating'],
    hotel_to_ski_distance: json['hotel_to_ski_distance'],
    hotel_cover_image: "assets/" + json['hotel_cover_image'],
  );
}

/*
{
"hotel_id": 1000,
"hotel_name": "Résidence Pierre & Vacances Premium les Crets",
"hotel_rating": 8.3,
"hotel_to_ski_distance": 6.7,
"hotel_cover_image": "cover/1000.jpg"
},*/
