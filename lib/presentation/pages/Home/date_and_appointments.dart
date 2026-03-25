import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DateAppointments extends StatelessWidget {
  final String doctorName;

  const DateAppointments({super.key, this.doctorName = "Dr. John Doe"});

  @override
  Widget build(BuildContext context) {
    DateTime today = DateTime.now();

    String date = DateFormat('dd MMM yyyy').format(today);
    String day = DateFormat('EEEE').format(today);

    List<String> timeSlots = [];
    for (int hour = 0; hour < 24; hour += 2) {
      DateTime slot = DateTime(today.year, today.month, today.day, hour);
      timeSlots.add(DateFormat('hh:mm a').format(slot));
    }

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Date + Day
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    date,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    day,
                    style: const TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Doctor Schedule
          Column(
            children: timeSlots.map((time) {
              return Container(
                margin: const EdgeInsets.symmetric(vertical: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          time,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          doctorName,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 30,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 50,
                              height: 20,
                              child: Row(
                                children: [Icon(Icons.star), Text("5")],
                              ),
                            ),
                            Container(
                              width: 50,
                              height: 20,
                              child: Row(
                                children: [Icon(Icons.comment), Text("5")],
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Container(
                              child: Row(
                                children: [
                                  Icon(Icons.question_mark)
                                ],
                              ),
                            ),
                            Container(
                              child: Row(
                                children: [
                                  Icon(Icons.favorite)
                                ],
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
