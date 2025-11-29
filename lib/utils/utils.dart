import 'package:delivery/core/enums/date_range_type.dart';
import 'package:delivery/utils/dates.dart';

class Utils {
  static final _dateRangeToType = {
    (Dates.today, Dates.today): DateRangeType.today,
    (
      Dates.today.subtract(Duration(days: Dates.today.weekday - 1)),
      Dates.today.add(
        Duration(
          days: 7 - Dates.today.weekday,
        ),
      ),
    ): DateRangeType.week,
    (
      DateTime(Dates.today.year, Dates.today.month),
      DateTime(Dates.today.year, Dates.today.month + 1).subtract(
        const Duration(days: 1),
      ),
    ): DateRangeType.month,
  };

  static DateRangeType getTypeByDateRange(DateTime from, DateTime to) {
    return _dateRangeToType[(from, to)] ?? DateRangeType.custom;
  }

  static ({DateTime from, DateTime to})? getDateRangeByType(
    DateRangeType type,
  ) {
    final filtered =
        _dateRangeToType.entries.where((element) => element.value == type);

    if (filtered.isNotEmpty) {
      return (
        from: filtered.first.key.$1,
        to: filtered.first.key.$2,
      );
    } else {
      return null;
    }
  }
}


