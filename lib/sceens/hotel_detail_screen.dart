import 'package:alps_hotel_poc_1/main.dart';
import 'package:alps_hotel_poc_1/models/hotel_detail.dart';
import 'package:alps_hotel_poc_1/sceens/book_screen.dart';
import 'package:alps_hotel_poc_1/widgets/base_scaffold.dart';
import 'package:flutter/material.dart';

class HotelDetailScreen extends StatefulWidget {
  const HotelDetailScreen({super.key, required this.model});

  final Map model;

  @override
  State<HotelDetailScreen> createState() => _HotelDetailScreenState();
}

class _HotelDetailScreenState extends State<HotelDetailScreen>
    with TickerProviderStateMixin {
  late final TabController tabController;

  @override
  void initState() {
    tabController = TabController(length: 2, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final model = widget.model;

    return BaseScaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          onPressed: () {
            context.back();
          },
          icon: Icon(Icons.arrow_back_ios),
        ),
        title: Text('Booking'),
      ),
      child: SingleChildScrollView(
        child: Column(
          spacing: 32,
          children: [
            TabBar(
              onTap: (value) {
                setState(() {});
              },
              labelColor: Colors.red,
              indicatorColor: Colors.transparent,
              controller: tabController,
              tabs: [
                Tab(text: 'Guest reviews'),
                Tab(text: 'Room selection'),
              ],
            ),

            Text(
              model['hotel_name'],
              style: TextStyle(fontWeight: .bold, fontSize: 32),
              textAlign: .center,
            ),

            [
              Column(
                spacing: 24,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: .all(),
                    ),

                    padding: .all(12),
                    child: Column(
                      spacing: 8,
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          'Ratings',
                          style: TextStyle(fontWeight: .bold, fontSize: 24),
                        ),
                        ...(model['guest_reviews']['ratings_categories']
                                as List)
                            .map((e) {
                              final c = Map.from(e);
                              return Column(
                                spacing: 4,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        c.keys.first,
                                        style: TextStyle(fontSize: 16),
                                      ),
                                      Spacer(),
                                      Text(
                                        c.values.first.toString(),
                                        style: TextStyle(fontSize: 16),
                                      ),
                                    ],
                                  ),
                                  ClipRRect(
                                    borderRadius: .circular(12),
                                    child: LinearProgressIndicator(
                                      backgroundColor: Colors.black12,
                                      color: Colors.black87,
                                      value: c.values.first / 10,
                                      minHeight: 8,
                                    ),
                                  ),
                                ],
                              );
                            }),
                      ],
                    ),
                  ),

                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: .all(),
                    ),
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(12),
                          child: Text(
                            'Reviews',
                            style: TextStyle(fontWeight: .bold, fontSize: 24),
                          ),
                        ),

                        SingleChildScrollView(
                          padding: .symmetric(horizontal: 12),
                          scrollDirection: .horizontal,
                          child: Row(
                            spacing: 16,
                            children:
                                (model['guest_reviews']['reviews_objects']
                                        as List)
                                    .map((e) {
                                      final String username = e['username'];
                                      final String country = e['country'];
                                      final String review_text =
                                          e['review_text'];

                                      return Container(
                                        height: 300,
                                        width: 250,
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          border: .all(),
                                        ),
                                        padding: .symmetric(horizontal: 8),
                                        child: Column(
                                          spacing: 12,
                                          children: [
                                            ListTile(
                                              contentPadding: .zero,
                                              dense: true,
                                              visualDensity: .compact,
                                              leading: CircleAvatar(
                                                backgroundColor: Colors.black54,
                                                foregroundColor: Colors.white,
                                                child: FittedBox(
                                                  fit: .cover,
                                                  child: Text(username[0]),
                                                ),
                                              ),
                                              title: Text(
                                                username,
                                                style: TextStyle(
                                                  color: Colors.black,
                                                  fontWeight: .bold,
                                                  fontSize: 16,
                                                ),
                                              ),
                                              subtitle: Text(
                                                country,
                                                style: TextStyle(
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ),

                                            Text(review_text),
                                          ],
                                        ),
                                      );
                                    })
                                    .toList(),
                          ),
                        ),

                        SizedBox(height: 24),
                      ],
                    ),
                  ),
                ],
              ),

              ///dddddddddddddddddddddddddddddddddddddddddddddddddd
              Builder(
                builder: (context) {
                  final rooms = model['rooms'];

                  return Column(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: .all(),
                        ),
                        padding: .all(12),
                        child: Column(
                          spacing: 12,
                          crossAxisAlignment: .start,
                          children: [
                            Text(
                              'Rooms',
                              style: TextStyle(fontWeight: .bold, fontSize: 24),
                            ),

                            Column(
                              spacing: 8,
                              children: (rooms as List).map((e) {
                                final room = RoomModel.fromJson(e);

                                return GestureDetector(
                                  onTap: () {
                                    context.go(
                                      BookScreen(model: model, roomModel: room),
                                    );
                                  },
                                  child: Container(
                                    height: 150,
                                    decoration: BoxDecoration(
                                      border: .all(),
                                      color: .lerp(
                                        Colors.grey,
                                        Colors.white,
                                        .8,
                                      ),
                                    ),
                                    padding: .all(8),
                                    child: Column(
                                      spacing: 8,
                                      crossAxisAlignment: .start,
                                      children: [
                                        Text(
                                          room.room_type,
                                          style: TextStyle(
                                            fontWeight: .bold,
                                            fontSize: 16,
                                          ),
                                        ),
                                        Text(
                                          'Bed: ${room.room_bed_type}  Total number of guests: ${room.room_total_number_of_guests}',
                                          style: TextStyle(
                                            fontWeight: .bold,
                                            fontSize: 12,
                                          ),
                                        ),

                                        Expanded(
                                          child: Row(
                                            children: [
                                              Align(
                                                alignment: .topStart,
                                                child: Container(
                                                  width: 200,
                                                  decoration: BoxDecoration(
                                                    border: .all(),
                                                    color: Colors.white,
                                                  ),
                                                  padding: .all(8),
                                                  child: Text(
                                                    room.room_features
                                                        .fold(
                                                          '',
                                                          (
                                                            previousValue,
                                                            element,
                                                          ) =>
                                                              '$previousValue, ' +
                                                              element,
                                                        )
                                                        .replaceFirst(', ', ''),
                                                    style: TextStyle(
                                                      fontSize: 10,
                                                    ),
                                                  ),
                                                ),
                                              ),

                                              Spacer(),

                                              Align(
                                                alignment: .bottomEnd,
                                                child: Row(
                                                  children: [
                                                    Icon(Icons.euro, size: 32),
                                                    Text(
                                                      room.room_price_for_one_night
                                                          .toString(),
                                                      style: TextStyle(
                                                        fontSize: 24,
                                                        fontWeight: .bold,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
            ][tabController.index],
          ],
        ),
      ),
    );
  }
}
