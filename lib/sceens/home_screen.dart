import 'package:alps_hotel_poc_1/app_ctrl.dart';
import 'package:alps_hotel_poc_1/main.dart';
import 'package:alps_hotel_poc_1/sceens/hotel_detail_screen.dart';
import 'package:alps_hotel_poc_1/widgets/base_scaffold.dart';
import 'package:flutter/material.dart';

import '../models/hotel_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final search = TextEditingController();

  @override
  Widget build(BuildContext context) {
    List<HotelModel> hotels = appCtrl.hotels;

    if (search.text.isNotEmpty) {
      hotels = hotels
          .where((element) => element.hotel_name.contains(search.text))
          .toList();
    }

    return BaseScaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Row(
          children: [
            Text('The Alps Hotel'),
            Image.asset(
              'assets/icon/france_national_flag.png',
              width: 24,
              fit: .fitWidth,
            ),
          ],
        ),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.person_outline)),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              onSubmitted: (value) {
                setState(() {});
              },
              controller: search,
              textInputAction: .search,
              decoration: InputDecoration(
                fillColor: Colors.white,
                filled: true,
                border: OutlineInputBorder(),
                hintText: 'Search a hotel name',
              ),
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              child: Column(
                spacing: 12,
                children: hotels
                    .map(
                      (e) => ListTile(
                        key: hotels.last.hotel_id == e.hotel_id
                            ? Key('aaa')
                            : null,
                        tileColor: Colors.white,
                        shape: RoundedRectangleBorder(side: .new()),
                        leading: OverflowBox(
                          fit: .deferToChild,
                          maxHeight: 88,
                          maxWidth: 88,
                          child: Image.asset(e.hotel_cover_image, fit: .cover),
                        ),
                        title: Text(
                          e.hotel_name,
                          style: TextStyle(fontWeight: .bold, fontSize: 16),
                        ),
                        subtitle: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: .start,
                                children: [
                                  Row(
                                    spacing: 4,
                                    children: [
                                      Text(
                                        e.hotel_rating.toString().padLeft(2),
                                      ),
                                      ...List.filled(
                                        4,
                                        Icon(
                                          Icons.star,
                                          color: .lerp(
                                            Colors.yellow,
                                            Colors.orange,
                                            .6,
                                          ),
                                          size: 18,
                                        ),
                                      ),
                                    ],
                                  ),

                                  Text(
                                    '${e.hotel_to_ski_distance} km from Alps\' ski lift',
                                  ),
                                ],
                              ),
                            ),

                            FilledButton(
                              style: FilledButton.styleFrom(
                                shape: RoundedRectangleBorder(side: .new()),
                                backgroundColor: Colors.grey,
                              ),
                              onPressed: () async {
                                if (e.hotel_id == 1000 || e.hotel_id == 1008) {
                                  context.go(
                                    HotelDetailScreen(
                                      model: await appCtrl.hotelDetails(
                                        e.hotel_id,
                                      ),
                                    ),
                                  );
                                }
                              },
                              child: Text(
                                'Book it',
                                style: TextStyle(
                                  fontWeight: .bold,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
