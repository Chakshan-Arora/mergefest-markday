import '../date_utils.dart';
import '../markday_event.dart';
import '../material.dart';
import 'month_grid.dart';
import 'month_header.dart';

/// A month calendar that puts a dot under each day that has events.
class MarkdayCalendar extends StatefulWidget {
  const MarkdayCalendar({
    super.key,
    this.events = const [],
    this.initialMonth,
    this.onDaySelected,
  });

  final List<MarkdayEvent> events;

  /// Defaults to the current month.
  final DateTime? initialMonth;

  final void Function(DateTime day, List<MarkdayEvent> events)? onDaySelected;

  @override
  State<MarkdayCalendar> createState() => _MarkdayCalendarState();
}

class _MarkdayCalendarState extends State<MarkdayCalendar> {
  late DateTime _month = firstOfMonth(widget.initialMonth ?? DateTime.now());
  DateTime? _selectedDay;

  void _showMonth(int offset) {
    setState(() => _month = addMonths(_month, offset));
  }

  void _selectDay(DateTime day, List<MarkdayEvent> events) {
    setState(() {
      _selectedDay = day;
      if (day.year != _month.year || day.month != _month.month) {
        _month = firstOfMonth(day);
      }
    });
    widget.onDaySelected?.call(day, events);
  }

  @override
  Widget build(BuildContext context) {
    final eventsByDay = <DateTime, List<MarkdayEvent>>{};
    for (final event in widget.events) {
      eventsByDay.putIfAbsent(dateOnly(event.date), () => []).add(event);
    }
    List<MarkdayEvent> eventsOn(DateTime day) =>
        eventsByDay[dateOnly(day)] ?? const [];

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        MonthHeader(
          month: _month,
          onPrevious: () => _showMonth(-1),
          onNext: () => _showMonth(1),
        ),
        MonthGrid(
          month: _month,
          today: DateTime.now(),
          selectedDay: _selectedDay,
          eventsOn: eventsOn,
          onDayTap: (day) => _selectDay(day, eventsOn(day)),
        ),
      ],
    );
  }
}
