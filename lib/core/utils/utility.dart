import 'package:flutter/material.dart';


enum SnackbarType { error, success,}

void showAppSnackbar({
  required  BuildContext context,
  required String description,
  required SnackbarType type,
}) {

  switch (type) {
    case SnackbarType.success:
          // CherryToast.success(
          //   toast
          //   title: Text('Success'),
          //   description: Text(description),
          //   toastPosition: Position.bottom,
      //);
      break;
    case SnackbarType.error:
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(description),
          backgroundColor: Colors.green,
        ),
      );
      break;
  }
}
