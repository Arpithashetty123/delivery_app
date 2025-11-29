import 'dart:io';

import 'package:delivery/core/enums/date_range_type.dart';
import 'package:delivery/core/enums/lang.dart';
import 'package:delivery/core/providers/lang_provider.dart';
import 'package:delivery/l10n/app_localizations.dart';
import 'package:delivery/l10n/app_localizations_en.dart';
import 'package:delivery/utils/dates.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher_string.dart';

extension BuildContextExtension on BuildContext {
  Size get size_ => MediaQuery.sizeOf(this);
  EdgeInsets get viewInsets => MediaQuery.viewInsetsOf(this);
  EdgeInsets get padding => MediaQuery.viewPaddingOf(this);

  bool get large => size_.width >= 1240;
  bool get medium => size_.width > 900 && size_.width < 1240;
  bool get small => size_.width <= 900;
  bool get panel => size_.width > 900;
  bool get extraSmall => size_.width < 600;

  ThemeData get theme => Theme.of(this);
  ColorScheme get scheme => theme.colorScheme;
  TextTheme get style => theme.textTheme;

  AppLocalizations get labels => AppLocalizations.of(this)!;

  AppLocalizations get en => AppLocalizationsEn();

  

  // AppLocalizations locale(Lang value) {
  //   return switch (value) {
  //     Lang.hi => hi,
  //     Lang.en => en,
  //   };
  // }

  // Future<dynamic> push(String name, {Object? extra, WidgetRef? ref}) async {
  //   if (ref != null) {
  //     // ref.read(dashboardNotifierProvider.notifier).setData(extra);
  //   } else {
  //     return Navigator.pushNamed(this, name, arguments: extra);
  //   }
  // }

  // void pop([Object? result]) {
  //   return Navigator.pop(this, result);
  // }

  // Future<dynamic> replace(String name, {Object? extra}) {
  //   return Navigator.pushReplacementNamed(this, name, arguments: extra);
  // }

  // void go([WidgetRef? ref]) {
  //   Navigator.pushNamedAndRemoveUntil(
  //     this,
  //     Root.route,
  //     (route) => false,
  //   );
  // }

  void message(dynamic value) {
    ScaffoldMessenger.of(this)
      ..removeCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          backgroundColor: scheme.inverseSurface,
          behavior: SnackBarBehavior.floating,
          content: Text(
            '$value',
            style: TextStyle(color: scheme.onInverseSurface),
          ),
        ),
      );
  }

  void toastMessage() {
    ScaffoldMessenger.of(this)
      ..removeCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          backgroundColor: scheme.inverseSurface,
          behavior: SnackBarBehavior.floating,
          content: Text(
            'One or more required fields are missing information. Please fill them out before submitting',
            style: TextStyle(color: scheme.onInverseSurface),
          ),
        ),
      );
  }

  Future<dynamic> showDialogSheet(
    Widget child,
  ) {
    if (extraSmall) {
      return showModalBottomSheet(
        context: this,
        isScrollControlled: true,
        builder: (context) => child,
      );
    } else {
      return showDialog(
        context: this,
        builder: (context) => Dialog(
          child: SizedBox(
            width: 576,
            child: child,
          ),
        ),
      );
    }
  }

  void error(dynamic e) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        backgroundColor: scheme.onErrorContainer,
        behavior: SnackBarBehavior.floating,
        content: Text(
          e is SocketException ? e.message : '$e',
          style: TextStyle(color: scheme.errorContainer),
        ),
      ),
    );
  }

  void launchMapRoute(dynamic lat, dynamic lng) {
    if (defaultTargetPlatform == TargetPlatform.iOS) {
      launchUrlString('comgooglemaps://?daddr=$lat,$lng',
          mode: LaunchMode.externalApplication);
    } else {
      launchUrlString(
        'https://www.google.com/maps/dir/?api=1&destination=$lat,$lng',
        mode: LaunchMode.externalApplication,
      );
    }
  }
}

extension AppLocalizationsExtension on AppLocalizations {
  String labelByDateRangeType(DateRangeType type) {
    return switch (type) {
      DateRangeType.today => today,
      DateRangeType.month => thisMonth,
      DateRangeType.week => thisWeek,
      DateRangeType.custom => custom,
    };
  }
}

// extension DoubleExtension on double {
//   String get asRupee =>
//       NumberFormat.currency(locale: "en_IN", symbol: "₹", decimalDigits: 1)
//           .format(toInt());
// }

// extension DoubleExtension on double {
//   String get asRupee {
//     String formattedValue = NumberFormat.currency(
//       locale: "en_IN",
//       symbol: "₹",
//       decimalDigits: 2,
//     ).format(this);

//     // Remove trailing zeros and decimal separator if all decimal digits are zero
//     formattedValue = formattedValue.replaceAll(RegExp(r'(\.0+)(?!.*\d)'), '');

//     return formattedValue;
//   }
// }
//

extension NumExtension on num {
  String asRupee(WidgetRef ref) {
    // final store = ref.read(getStoreProvider).value!;
    String formattedValue = NumberFormat.currency(
      locale: "en_IN",
      symbol: '₹',
      decimalDigits: 2,
    ).format(this);

    // Remove trailing zeros and decimal separator if all decimal digits are zero
    formattedValue = formattedValue.replaceAll(RegExp(r'(\.0+)(?!.*\d)'), '');

    return formattedValue;
  }
}

extension IntExtension on int {
  int? get crim => this == 0 ? null : this;

  String get ordinal {
    if (this % 100 >= 11 && this % 100 <= 13) {
      return "${this}th";
    }

    switch (this % 10) {
      case 1:
        return "${this}st";
      case 2:
        return "${this}nd";
      case 3:
        return "${this}rd";
      default:
        return "${this}th";
    }
  }
}

extension NumExtension1 on num {
  // String get asRupee =>
  //     NumberFormat.currency(locale: "en_IN", symbol: "₹", decimalDigits: 0)
  //         .format(this);

  num? get crim => this == 0 ? null : this;
}

extension StringExtension on String {
  String? get crim => trim().isEmpty ? null : trim();

  String get initial {
    if (trim().isEmpty) {
      return "";
    }
    List<String> nameParts = trim().split(' ');
    if (nameParts.isNotEmpty) {
      String initials = nameParts[0][0];
      if (nameParts.length > 1) {
        initials += nameParts[1][0];
      }
      return initials;
    } else {
      return "";
    }
  }

  String get capLabel {
    String result = replaceAllMapped(RegExp(r'[A-Z]'), (match) {
      return ' ${match.group(0)!}';
    });
    return result[0].toUpperCase() + result.substring(1);
  }
}

extension DateTimeExtension on DateTime {
  String get dataDate => DateFormat('yyyy-MM-dd').format(this);
  String get formatDate => DateFormat('dd MMM yyyy').format(this);
  String get labelDateTime => DateFormat('dd MMM hh:mm a').format(this);
  String get labelDate => DateFormat('dd MMM').format(this);

  String get dateLabel => DateFormat("dd-MM-yyyy").format(this);
  String get dateLabel2 => DateFormat("dd MMM, yyyy").format(this);
  String get dateTimeLabel => DateFormat("dd MMM yyyy hh:mm a").format(this);
  String get timeLabel => DateFormat("hh:mm a").format(this);
  String get timeData => DateFormat("hh:mm a").format(this);

  String get dateMonth => DateFormat("dd MMM").format(this);

  String get date => DateFormat("yyyy-MM-dd").format(this);

  String get dateLabel3 {
    final today = Dates.today;
    if (year == today.year && month == today.month && day == today.day) {
      return "Today";
    } else if (year == today.year &&
        month == today.month &&
        day == today.day - 1) {
      return "Yesterday";
    } else {
      return DateFormat("dd MMM, yyyy").format(this);
    }
  }
}

extension DurationExtension on Duration {
  String get mini {
    final hours = inHours.remainder(24);
    final min = inMinutes.remainder(60);
    return inDays != 0
        ? "${inDays}d "
        : hours != 0
            ? "${hours}h"
            : min != 0
                ? "${min}m"
                : "Now";
  }
}

extension WidgetRefExtension on WidgetRef {
  Lang get lang => watch(langProvider);

  String get currencySymbol =>
      // read(getStoreProvider).value!.currencySymbol ??
      "₹";

  // void go([WidgetRef? ref]) {
  //   state?.pushNamedAndRemoveUntil(
  //     Root.route,
  //     (route) => false,
  //   );
  // }
}

extension ListOfWidgetExtension on List<Widget> {
  List<Widget> zipped(Widget separator) {
    if (isEmpty) {
      return [];
    }
    return List.generate(length * 2 - 1, (index) {
      if (index.isEven) {
        return this[index ~/ 2];
      } else {
        return separator;
      }
    });
  }
}

extension ListExtension<T> on List<T> {
  List<T>? get crim {
    return isEmpty ? null : this;
  }
}
