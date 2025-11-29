
// ignore_for_file: constant_identifier_names
import 'dart:developer' as dev;
 
import 'package:flutter/foundation.dart';
 
 
enum Logger {
  Black("30"),
  Red("31"),
  Green("92"),
  Yellow("33"),
  Orange("38;5;208"),
  Blue("34"),
  BrightBlue("94"),
  Magenta("35"),
  Cyan("36"),
  White("37");
 
  final String code;
  const Logger(this.code);
 
  void log(String text) {
    if(!kIsWeb){
      dev.log(text);
    } else {
      var lines = text.split('\n');
      for (var line in lines) {
        if (kDebugMode) {
          print('\x1B[${code}m$line\x1B[0m');
        }
      }
    }
  }
}