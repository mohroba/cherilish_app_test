import 'package:cherlish/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';


class UpperCaseTextFormatter extends TextInputFormatter {
  final RegExp disallowedPattern = RegExp(r'[^a-zA-Z\s]'); // Example: Disallow numbers

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    final List<String> words = newValue.text.split(RegExp(r'\s'));
    final List<String> capitalizedWords = [];

    for (String word in words) {
      if (word.isNotEmpty) {
        final String capitalizedWord =
            '${word[0].toUpperCase()}${word.substring(1)}';
        capitalizedWords.add(capitalizedWord);
      } else {
        capitalizedWords.add(word); // Preserve spaces
      }
    }

    final String newText = capitalizedWords.join(' ');

    return TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(offset: newText.length),
    );
  }
}

String capitalize(String value) {
  if (value.trim().isEmpty) return "";
  return "${value[0].toUpperCase()}${value.substring(1).toLowerCase()}";
}


const numberPattern = r'(^(?:[+0]9)?[0-9]{6,12}$)';

const passwordPattern =
    r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$';
const emailPattern =
    r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$';

const namePattern =r'^[A-Z][a-z]*$';


SizedBox heightGap(double height) {
  return SizedBox(
    height: height,
  );
}

SizedBox widthGap(double width) {
  return SizedBox(
    width: width,
  );
}

double deviceHeight(BuildContext context) {
  return MediaQuery.of(context).size.height;
}

double deviceWidth(BuildContext context) {
  return MediaQuery.of(context).size.width;
}

Future<dynamic> showMyDialog(
    {BuildContext? context,
      double? radius,
      Widget? widget,
      bool? barrierDismissible}) async {
  return showDialog<void>(
    context: context!,
    barrierDismissible: barrierDismissible ?? true,
    builder: (BuildContext context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius ?? 0)),
        content: widget,
      );
    },
  );
}

class UpperCaseFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    return TextEditingValue(
      text: newValue.text.toUpperCase(),
      selection: newValue.selection,
    );
  }
}

String getDateFormatted(String? data) {
  if (data == null || data == '') {
    return '';
  }
  var parsedDate = DateTime.parse(data);

  // var outputFormat = DateFormat.yMMMd('en_US');
  var outputFormat = DateFormat("dd-MM-yyyy");
  return outputFormat.format(parsedDate);
  //  '${parsedDate.day}/${parsedDate.month}/${parsedDate.year}';
}

String getTimeFormatted(String? data) {
  if (data == null || data.isEmpty) {
    return '';
  }

  final dateTime = DateTime.parse(data);

  final localTime = dateTime.toLocal();

  final format = DateFormat.jm(); // 'jm' represents 5:30 PM format
  return format.format(localTime);
}



void showSnackBar({
  BuildContext? context,
  String? message,
  bool isSuccess = true,
}) {
  final snackBar = SnackBar(
    elevation: 6,
    duration: const Duration(seconds: 1),
    behavior: SnackBarBehavior.floating,
    content: Row(
      children: [
        isSuccess
            ? const Icon(Icons.check, color: kPureWhite)
            : const Icon(Icons.error_outline_rounded,
            color: kPureWhite),
        widthGap(10),
        Flexible(
            child: Text(
              message ?? "",
              overflow: TextOverflow.fade,
            )),
      ],
    ),
    backgroundColor: isSuccess ? Colors.green : kRedDE,
  );
  ScaffoldMessenger.of(context!).showSnackBar(snackBar);
}




final kToday = DateTime.now();
final kFirstDay = DateTime(kToday.year, kToday.month - 3, kToday.day);
final kLastDay = DateTime(kToday.year, kToday.month + 3, kToday.day);
