// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:markday/markday.dart';

enum SampleEventType {
  assessment('Online assessment', Color(0xFF3F51B5)),
  test('Test', Color(0xFFF57C00)),
  interview('Interview', Color(0xFF2E7D32)),
  deadline('Deadline', Color(0xFFC62828));

  const SampleEventType(this.label, this.color);

  final String label;
  final Color color;
}

// Dates are relative to today so there is always something upcoming.
// All the companies are made up.
List<MarkdayEvent> sampleEvents(DateTime today) {
  DateTime day(int offset, [int hour = 10, int minute = 0]) =>
      DateTime(today.year, today.month, today.day + offset, hour, minute);

  return [
    MarkdayEvent(
      title: 'Acme Corp resume deadline',
      date: day(-3, 23, 59),
      color: SampleEventType.deadline.color,
    ),
    MarkdayEvent(
      title: 'Acme Corp online assessment',
      date: day(1, 18),
      color: SampleEventType.assessment.color,
      description: '90 minutes, 3 coding questions',
    ),
    MarkdayEvent(
      title: 'Globex aptitude test',
      date: day(3, 11),
      color: SampleEventType.test.color,
      description: 'Lecture Hall Complex, room L-1',
    ),
    MarkdayEvent(
      title: 'Globex online assessment',
      date: day(3, 17),
      color: SampleEventType.assessment.color,
    ),
    MarkdayEvent(
      title: 'Initech pre-placement talk',
      date: day(5, 16),
      color: SampleEventType.test.color,
    ),
    MarkdayEvent(
      title: 'Acme Corp interviews',
      date: day(8, 9),
      color: SampleEventType.interview.color,
      description: 'Shortlist out the evening before',
    ),
    MarkdayEvent(
      title: 'Umbrella Labs resume deadline',
      date: day(8, 23, 59),
      color: SampleEventType.deadline.color,
    ),
    MarkdayEvent(
      title: 'Umbrella Labs online assessment',
      date: day(8, 20),
      color: SampleEventType.assessment.color,
    ),
    MarkdayEvent(
      title: 'Hooli coding round',
      date: day(8, 14),
      color: SampleEventType.test.color,
    ),
    MarkdayEvent(
      title: 'Globex interviews',
      date: day(12, 10),
      color: SampleEventType.interview.color,
    ),
    MarkdayEvent(
      title: 'Initech online assessment',
      date: day(19, 18, 30),
      color: SampleEventType.assessment.color,
    ),
    MarkdayEvent(
      title: 'Hooli interviews',
      date: day(26, 9, 30),
      color: SampleEventType.interview.color,
    ),
  ];
}
