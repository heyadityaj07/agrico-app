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
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

import '/auth/firebase_auth/account_deletion.dart' as account_deletion;
import '/auth/firebase_auth/apple_auth.dart' as apple_auth;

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
      // Match the existing Apple sign-in nonce flow: Apple receives the
      // SHA-256 nonce and Firebase receives the raw nonce with the ID token.
      final rawNonce = apple_auth.generateNonce();
      final nonce = apple_auth.sha256ofString(rawNonce);
      final apple = await SignInWithApple.getAppleIDCredential(
        scopes: const [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
        nonce: nonce,
      );
      final identityToken = apple.identityToken;
      if (identityToken == null) {
        return false;
      }
      await user.reauthenticateWithCredential(
        account_deletion.buildAppleReauthenticationCredential(
          identityToken: identityToken,
          rawNonce: rawNonce,
        ),
      );
      return true;
    }
    return false;
  } on FirebaseAuthException {
    return false;
  } catch (_) {
    return false;
  }
}
