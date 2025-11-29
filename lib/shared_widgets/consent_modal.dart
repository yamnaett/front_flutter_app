import 'package:flutter/material.dart';

typedef ConsentCallback = void Function(bool accepted);

Future<void> showConsentDialog({
  required BuildContext context,
  required ConsentCallback onResult,
  String message =
      'Nous analysons uniquement votre visage pendant la session pour améliorer vos recommandations.',
}) {
  return showDialog<void>(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text('Consentement caméra'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              onResult(false);
            },
            child: const Text('Refuser'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              onResult(true);
            },
            child: const Text('Accepter'),
          ),
        ],
      );
    },
  );
}

