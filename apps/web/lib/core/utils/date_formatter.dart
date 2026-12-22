abstract final class DateFormatter {
  static const List<String> _monthsCapitalized = [
    'Jan.',
    'Fev.',
    'Mar.',
    'Abr.',
    'Mai.',
    'Jun.',
    'Jul.',
    'Ago.',
    'Set.',
    'Out.',
    'Nov.',
    'Dez.',
  ];

  static const List<String> _monthsLowercase = [
    'jan.',
    'fev.',
    'mar.',
    'abr.',
    'mai.',
    'jun.',
    'jul.',
    'ago.',
    'set.',
    'out.',
    'nov.',
    'dez.',
  ];

  static String formatMonthYear(String isoDate) {
    final parsed = DateTime.tryParse(isoDate);
    if (parsed == null) {
      return isoDate;
    }
    return '${_monthsCapitalized[parsed.month - 1]} de ${parsed.year}';
  }

  static String formatMonthYearPeriod(
    String startDate,
    String? endDate, {
    String presentLabel = 'Atual',
    String separator = ' – ',
  }) {
    final end = endDate == null ? presentLabel : formatMonthYear(endDate);
    return '${formatMonthYear(startDate)}$separator$end';
  }

  static String formatDayMonthYear(String isoDate) {
    final parsed = DateTime.tryParse(isoDate);
    if (parsed == null) {
      return isoDate;
    }
    final day = parsed.day.toString().padLeft(2, '0');
    return '$day de ${_monthsLowercase[parsed.month - 1]} de ${parsed.year}';
  }

  static String formatDayMonthYearPeriod(String startDate, String? endDate) {
    if (endDate == null) {
      return formatDayMonthYear(startDate);
    }
    return '${formatDayMonthYear(startDate)} – ${formatDayMonthYear(endDate)}';
  }

  static String extractYear(String isoDate) {
    final parsed = DateTime.tryParse(isoDate);
    if (parsed == null) {
      return isoDate;
    }
    return parsed.year.toString();
  }
}
