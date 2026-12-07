// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:firebase_auth/firebase_auth.dart';

Future<bool> reauthenticateForAccountDeletion(
  BuildContext context,
  String password,
) async {
  final user = FirebaseAuth.instance.currentUser;
  if (user == null) {
    return false;
  }

  try {
    final providerIds =
        user.providerData.map((provider) => provider.providerId).toSet();
    if (providerIds.contains('password') && password.isNotEmpty) {
      final email = user.email;
      if (email == null) {
        return false;
      }
      await user.reauthenticateWithCredential(
        EmailAuthProvider.credential(email: email, password: password),
      );
      return true;
    }
    if (providerIds.contains('google.com')) {
      await user.reauthenticateWithProvider(GoogleAuthProvider());
      return true;
    }
    if (providerIds.contains('apple.com')) {
      await user.reauthenticateWithProvider(AppleAuthProvider());
      return true;
    }
    return false;
  } on FirebaseAuthException {
    return false;
  } catch (_) {
    return false;
  }
}
