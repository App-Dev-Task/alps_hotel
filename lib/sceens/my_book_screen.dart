import 'package:alps_hotel_poc_1/app_ctrl.dart';
import 'package:alps_hotel_poc_1/widgets/base_scaffold.dart';
import 'package:flutter/material.dart';

import '../main.dart';

class MyBookScreen extends StatefulWidget {
  const MyBookScreen({super.key});

  @override
  State<MyBookScreen> createState() => _MyBookScreenState();
}

class _MyBookScreenState extends State<MyBookScreen> {
  @override
  Widget build(BuildContext context) {
    return BaseScaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          onPressed: () {
            context.back();
          },
          icon: Icon(Icons.arrow_back_ios),
        ),
        title: Text('My bookings'),
      ),
      child: Column(
        children: [
          Container(
            width: .infinity,
            decoration: BoxDecoration(border: Border(bottom: .new())),
            padding: .all(8),
            child: Text(
              'List of my bookings',
              style: TextStyle(fontWeight: .bold, fontSize: 18),
            ),
          ),

          SingleChildScrollView(
            padding: .all(16),
            child: Column(
              spacing: 8,
              children: appCtrl.books.indexed.map((e) {
                final m = e.$2;

                return ListTile(
                  tileColor: Colors.white,
                  leading: Text(
                    '${e.$1 + 1}',
                    style: TextStyle(fontWeight: .bold, fontSize: 32),
                  ),
                  title: Text(
                    m.name,
                    style: TextStyle(fontWeight: .bold, fontSize: 24),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        '${m.date}\n${m.adult} Adults, ${m.child} Children, ${m.room} Room',
                        style: TextStyle(fontSize: 18),
                      ),
                      Text(
                        '${m.type.v}   ${m.pay.v}',
                        style: TextStyle(fontSize: 12),
                      ),
                      Row(
                        mainAxisAlignment: .end,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.euro, size: 40),
                              Text(
                                m.price.toString(),
                                style: TextStyle(
                                  fontWeight: .bold,
                                  fontSize: 32,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
