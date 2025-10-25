import 'dart:math';

import 'package:flutter/material.dart';
import 'package:humhum_admin/l10n/app_translations.dart';
import 'package:humhum_admin/misc/api_codes.dart';
import 'package:humhum_admin/misc/app_theme.dart';
import 'package:humhum_admin/models/api/api_response.dart';

class Utils {
  static Future<void> showAlert(
      BuildContext context, String title, String message,
      {bool barrierDismissible = true,
      String? actionButtonText,
      Color actionTextButtonColor = AppTheme.accent}) async {
    return showDialog(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (context) {
        return AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: <Widget>[
            TextButton(
              child: Text(actionButtonText ?? AppTr.of(context).ok,
                  style: TextStyle(color: actionTextButtonColor)),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        );
      },
    );
  }

  static Future<ConfirmAction?> showConfirmationDialog(
      BuildContext context,
      String title,
      String message,
      String? positiveButton,
      String? negativeButton) {
    return showDialog<ConfirmAction>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: <Widget>[
            TextButton(
              child: Text(negativeButton ?? AppTr.of(context).cancel,
                  style: const TextStyle(color: AppTheme.accent)),
              onPressed: () {
                Navigator.of(context).pop(ConfirmAction.cancel);
              },
            ),
            TextButton(
              child: Text(positiveButton ?? AppTr.of(context).ok,
                  style: const TextStyle(color: AppTheme.accent)),
              onPressed: () {
                Navigator.of(context).pop(ConfirmAction.accept);
              },
            )
          ],
        );
      },
    );
  }

  static Future<void> showFullScreenProgressDialog(BuildContext context) async {
    return showDialog(
        context: context,
        useSafeArea: true,
        barrierDismissible: false,
        barrierColor: AppTheme.primary,
        builder: (context) {
          return WillPopScope(
            child: const Center(child: CircularProgressIndicator(value: null)),
            onWillPop: () async => false,
          );
        });
  }

  static Future<void> showProgressDialog(
      BuildContext context, String? message) {
    return showDialog(
      context: context,
      useSafeArea: true,
      barrierDismissible: false,
      builder: (context) {
        return WillPopScope(
          child: AlertDialog(
            content: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const CircularProgressIndicator(value: null),
                message?.isNotEmpty == true
                    ? Padding(
                        padding: const EdgeInsets.all(8),
                        child: Text(message!),
                      )
                    : const SizedBox(height: 0),
              ],
            ),
          ),
          onWillPop: () async => false,
        );
      },
    );
  }

  static List<String> getErrorMessages(
      ApiResponse apiResponse, BuildContext context) {
    if (apiResponse.code == ApiCodes.connectionFailed) {
      return [AppTr.of(context).errorConnection];
    }

    return apiResponse.messages;
  }

  static bool shouldSignOut(int code) {
    bool shouldSignOut;

    switch (code) {
      case ApiCodes.accountDoesNotExist:
      case ApiCodes.accountIsBlocked:
      case ApiCodes.accountIsPending:
        shouldSignOut = true;
        break;
      default:
        shouldSignOut = false;
    }

    return shouldSignOut;
  }

  static String generateRandomString(int length) {
    final Random random = Random();
    const availableChars =
        'AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsTtUuVvWwXxYyZz1234567890';
    final randomString = List.generate(length,
            (index) => availableChars[random.nextInt(availableChars.length)])
        .join();

    return randomString;
  }
}

enum ConfirmAction { accept, cancel }
