import 'package:flutter/material.dart';

class Utils {
  static void showLoaderDialog(BuildContext context,
      {String title = "Loading..."}) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => WillPopScope(
        onWillPop: () async => false,
        child: const AlertDialog(
          insetPadding: EdgeInsets.zero,
          backgroundColor: Colors.transparent,
          contentPadding: EdgeInsets.zero,
          surfaceTintColor: Colors.transparent,
          content: Center(
            child: SizedBox(
              width: 50, // Set a fixed width
              height: 50, // Set a fixed height
              child: CircularProgressIndicator(),
            ),
          ),
        ),
      ),
    );
  }
}