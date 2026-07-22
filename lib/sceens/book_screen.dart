import 'package:alps_hotel_poc_1/app_ctrl.dart';
import 'package:alps_hotel_poc_1/models/book_model.dart';
import 'package:alps_hotel_poc_1/models/hotel_detail.dart';
import 'package:alps_hotel_poc_1/sceens/my_book_screen.dart';
import 'package:alps_hotel_poc_1/widgets/base_scaffold.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

import '../main.dart';

enum BookType {
  type1('For sightseeing'),
  type2('€150 For business with a meeting room');

  final String v;

  const BookType(this.v);
}

enum Pay {
  Credit("Credit card"),
  E("E-Pay"),
  Cash("Cash");

  final String v;

  const Pay(this.v);
}

class BookScreen extends StatefulWidget {
  const BookScreen({super.key, required this.model, required this.roomModel});

  final Map model;
  final RoomModel roomModel;

  @override
  State<BookScreen> createState() => _BookScreenState();
}

class _BookScreenState extends State<BookScreen> {
  final name1 = TextEditingController();
  final name2 = TextEditingController();

  final node1 = FocusNode();
  final node2 = FocusNode();

  final dateT1 = TextEditingController();
  final dateT2 = TextEditingController();
  final adultT = TextEditingController(text: '1');
  final childT = TextEditingController(text: '0');

  BookType? type;
  Pay? pay;

  DateTime? get date1 => DateFormat('EEE, MMM dd yyyy').tryParse(dateT1.text);

  DateTime? get date2 => DateFormat('EEE, MMM dd yyyy').tryParse(dateT2.text);

  int get adult => int.tryParse(adultT.text) ?? 0;

  int get child => int.tryParse(childT.text) ?? 0;

  int get roomCount =>
      ((adult + child) / widget.roomModel.room_total_number_of_guests).ceil();

  int get price =>
      roomCount * widget.roomModel.room_price_for_one_night +
      (type == .type2 ? 150 : 0);

  @override
  void initState() {
    super.initState();

    node1.addListener(() {
      if (!node1.hasFocus) {
        dateT1.text = format(dateT1.text) ?? '';
        setState(() {});
      }
    });
    node2.addListener(() {
      if (!node2.hasFocus) {
        dateT2.text = format(dateT2.text) ?? '';
        setState(() {});
      }
    });
  }

  String? format(String t) {
    DateTime? dateTime;

    for (var f in ['MM/dd/yyyy', 'MM-dd-yyyy', 'MMM dd yyyy']) {
      try {
        dateTime = DateFormat(f).parseStrict(t);
        break;
      } catch (_) {}
    }

    if (dateTime == null) return null;

    return DateFormat('EEE, MMM dd yyyy').format(dateTime);
  }

  @override
  Widget build(BuildContext context) {
    final model = widget.model;
    final room = widget.roomModel;

    return BaseScaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          onPressed: () {
            context.back();
          },
          icon: Icon(Icons.arrow_back_ios),
        ),
        title: Text('Booking Confirm'),
      ),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: .infinity,
              decoration: BoxDecoration(border: Border(bottom: .new())),
              padding: .all(8),
              child: Text(
                'You are going to reserve:',
                style: TextStyle(fontWeight: .bold, fontSize: 18),
              ),
            ),

            SizedBox(height: 40),

            Text(
              model['hotel_name'],
              style: TextStyle(fontWeight: .bold, fontSize: 32),
              textAlign: .center,
            ),

            Container(
              decoration: BoxDecoration(color: Colors.white, border: .all()),
              padding: .all(8),
              margin: .all(8),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(
                    room.room_type,
                    style: TextStyle(fontWeight: .bold, fontSize: 16),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Bed: ${room.room_bed_type}  Total number of guests: ${room.room_total_number_of_guests}',
                          style: TextStyle(fontWeight: .bold, fontSize: 12),
                        ),
                      ),

                      Row(
                        children: [
                          Icon(Icons.euro, size: 18),
                          Text(
                            room.room_price_for_one_night.toString(),
                            style: TextStyle(fontSize: 12, fontWeight: .bold),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Container(
              decoration: BoxDecoration(border: .all(), color: Colors.white),
              padding: .all(12),
              child: Column(
                spacing: 12,
                crossAxisAlignment: .start,
                children: [
                  Text(
                    'Form',
                    style: TextStyle(fontWeight: .bold, fontSize: 24),
                  ),

                  GridView(
                    shrinkWrap: true,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 4,
                      mainAxisSpacing: 4,
                      childAspectRatio: 2 / 1,
                    ),
                    children: [
                      Container(
                        decoration: BoxDecoration(border: .all()),
                        padding: .all(8),
                        child: Column(
                          crossAxisAlignment: .start,
                          children: [
                            Text('First Name', style: TextStyle(fontSize: 20)),
                            TextField(
                              maxLength: 15,
                              controller: name1,
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(
                                  RegExp(r'[A-Za-z]'),
                                ),
                              ],
                              style: TextStyle(fontWeight: .bold, fontSize: 20),
                              decoration: InputDecoration(
                                counterText: '',
                                border: .none,
                                hintText: 'First Name',
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(border: .all()),
                        padding: .all(8),
                        child: Column(
                          crossAxisAlignment: .start,
                          children: [
                            Text('Last Name', style: TextStyle(fontSize: 20)),
                            TextField(
                              maxLength: 15,
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(
                                  RegExp(r'[A-Za-z]'),
                                ),
                              ],
                              controller: name2,
                              style: TextStyle(fontWeight: .bold, fontSize: 20),
                              decoration: InputDecoration(
                                counterText: '',
                                border: .none,
                                hintText: 'Last Name',
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(border: .all()),
                        padding: .all(8),
                        child: Column(
                          crossAxisAlignment: .start,
                          children: [
                            Text(
                              'Check-in date',
                              style: TextStyle(fontSize: 20),
                            ),
                            TextField(
                              inputFormatters: [],
                              controller: dateT1,
                              focusNode: node1,
                              style: TextStyle(fontWeight: .bold, fontSize: 20),
                              decoration: InputDecoration(
                                border: .none,
                                hintText: 'Check-in date',
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(border: .all()),
                        padding: .all(8),
                        child: Column(
                          crossAxisAlignment: .start,
                          children: [
                            Text(
                              'Check-out date',
                              style: TextStyle(fontSize: 20),
                            ),
                            TextField(
                              controller: dateT2,
                              focusNode: node2,
                              style: TextStyle(fontWeight: .bold, fontSize: 20),
                              decoration: InputDecoration(
                                border: .none,
                                hintText: 'Check-out date',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  Text(
                    room.room_type,
                    style: TextStyle(fontWeight: .bold, fontSize: 18),
                  ),

                  Row(
                    spacing: 8,
                    children: [
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(border: .all()),
                          padding: .all(8),
                          child: Column(
                            crossAxisAlignment: .start,
                            children: [
                              Text('Adults', style: TextStyle(fontSize: 20)),
                              TextField(
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                ],
                                onChanged: (value) {
                                  setState(() {});
                                },
                                controller: adultT,
                                style: TextStyle(
                                  fontWeight: .bold,
                                  fontSize: 20,
                                ),
                                decoration: InputDecoration(
                                  border: .none,
                                  hintText: 'Adults',
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(border: .all()),
                          padding: .all(8),
                          child: Column(
                            crossAxisAlignment: .start,
                            children: [
                              Text('Children', style: TextStyle(fontSize: 20)),
                              TextField(
                                onChanged: (value) {
                                  setState(() {});
                                },
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                ],
                                controller: childT,
                                style: TextStyle(
                                  fontWeight: .bold,
                                  fontSize: 20,
                                ),
                                decoration: InputDecoration(
                                  border: .none,
                                  hintText: 'Children',
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: .start,
                          spacing: 12,
                          children: [
                            Text('Room', style: TextStyle(fontSize: 20)),
                            Text(
                              roomCount.toString(),
                              style: TextStyle(fontSize: 20),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  Container(
                    decoration: BoxDecoration(border: .all()),
                    padding: .all(8),
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          'Travel for business?',
                          style: TextStyle(fontSize: 20),
                        ),

                        RadioGroup(
                          onChanged: (value) {
                            if (value == null) return;
                            setState(() {
                              type = value;
                            });
                          },
                          groupValue: type,
                          child: Row(
                            crossAxisAlignment: .end,
                            children: BookType.values
                                .map(
                                  (e) => Expanded(
                                    child: Material(
                                      color: Colors.transparent,
                                      child: RadioListTile(
                                        tileColor: Colors.white,
                                        contentPadding: .zero,
                                        horizontalTitleGap: 0,
                                        dense: true,
                                        value: e,
                                        title: Text(
                                          e.v,
                                          style: TextStyle(
                                            fontWeight: .bold,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                )
                                .toList(),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(border: .all()),
                          padding: .all(8),
                          child: Column(
                            crossAxisAlignment: .start,
                            children: [
                              Text(
                                'Which way to pay?',
                                style: TextStyle(fontSize: 20),
                              ),

                              RadioGroup<Pay>(
                                onChanged: (value) {
                                  if (value == null) return;
                                  setState(() {
                                    pay = value;
                                  });
                                },
                                groupValue: pay,
                                child: Row(
                                  crossAxisAlignment: .end,
                                  children: Pay.values
                                      .map(
                                        (e) => Expanded(
                                          child: Material(
                                            color: Colors.transparent,
                                            child: RadioListTile(
                                              tileColor: Colors.white,
                                              contentPadding: .zero,
                                              horizontalTitleGap: 0,
                                              dense: true,
                                              value: e,
                                              title: Text(
                                                e.v,
                                                style: TextStyle(
                                                  fontWeight: .bold,
                                                  fontSize: 14,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      )
                                      .toList(),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      SizedBox(width: 12),

                      Icon(Icons.euro, size: 42),

                      Text(
                        price.toString(),
                        style: TextStyle(fontWeight: .bold, fontSize: 40),
                      ),
                    ],
                  ),

                  FilledButton(
                    style: FilledButton.styleFrom(
                      shape: RoundedRectangleBorder(side: .new()),
                      backgroundColor: Colors.grey,
                      padding: .symmetric(vertical: 14),
                    ),
                    onPressed: () async {
                      show(m) => showCupertinoDialog(
                        context: context,
                        builder: (context) => CupertinoAlertDialog(
                          title: Text(m),
                          actions: [
                            CupertinoButton(
                              child: Text('Yes'),
                              onPressed: () {
                                context.back();
                              },
                            ),
                          ],
                        ),
                      );

                      if (name1.text.isEmpty | name2.text.isEmpty) {
                        show('이름은 필수 값입니다.');
                        return;
                      }
                      if (adult == 0) {
                        show('성인 예약은 필수 입니다.');
                        return;
                      }
                      if (adult > 5 || child > adult * 2) {
                        show('예약 인원이 범위를 벗어났습니다.');
                        return;
                      }

                      if (date1 == null || date2 == null) {
                        show('체크인/아웃 날짜는 필수 입니다.');
                        return;
                      }

                      if (!date1!.isAfter(DateTime.now())) {
                        show('체크인 날짜는 이후의 날짜 이어야 합니다.');
                        return;
                      }

                      if (!date2!.isAfter(date1!)) {
                        show('체크아웃 날짜는 체크인 날짜 이후에만 설정 가능합니다.');
                        return;
                      }

                      if (type == null || pay == null) {
                        show('여행 유형 및 지불 방식은 필수 입니다.');
                        return;
                      }

                      showCupertinoDialog(
                        context: context,
                        builder: (context) => CupertinoAlertDialog(
                          title: Text('Are you going to book this room?'),
                          actions: [
                            CupertinoButton(
                              child: Text('No'),
                              onPressed: () {
                                context.back();
                              },
                            ),
                            CupertinoButton(
                              child: Text('Yes'),
                              onPressed: () {
                                appCtrl.books.add(
                                  BookModel(
                                    name: '${name1.text} ${name2.text}',
                                    date: '${dateT1.text} to ${dateT2.text}',
                                    adult: adult,
                                    child: child,
                                    room: roomCount,
                                    type: type!,
                                    pay: pay!,
                                    price: price,
                                  ),
                                );
                                context.back();
                                context.go(MyBookScreen());
                              },
                            ),
                          ],
                        ),
                      );
                    },
                    child: Row(
                      mainAxisAlignment: .center,
                      children: [
                        Text(
                          'Book now',
                          style: TextStyle(fontWeight: .bold, fontSize: 18),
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
  }
}
