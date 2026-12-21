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

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/auth/firebase_auth/auth_util.dart';

Future<void> submitReferenceSuggestion(
  BuildContext context,
  String listType,
  String rawValue,
) async {
  final value = rawValue.trim();
  if (value.isEmpty ||
      !['farm_types', 'farm_specialties', 'farm_practices']
          .contains(listType)) {
    return;
  }

  final normalized = value.toLowerCase();
  final language = FFLocalizations.of(context).languageCode.toLowerCase();
  final languageCode = language.startsWith('fr') ? 'fr' : 'en';
  final db = FirebaseFirestore.instance;
  final configs = await db.collection('config').limit(1).get();
  if (configs.docs.isNotEmpty) {
    final items = configs.docs.first.data()[listType];
    if (items is Iterable) {
      for (final item in items) {
        if (item is Map) {
          final identifiers = [item['id'], item['en'], item['fr']];
          if (identifiers.any((entry) =>
              entry is String && entry.trim().toLowerCase() == normalized)) {
            return;
          }
        }
      }
    }
  }

  final user = FirebaseAuth.instance.currentUser;
  final submittingUser = currentUserReference;
  if (user == null || submittingUser == null) return;

  final duplicates = await db
      .collection('reference_suggestions')
      .where('user_ref', isEqualTo: submittingUser)
      .where('list_type', isEqualTo: listType)
      .where('normalized_value', isEqualTo: normalized)
      .where('status', isEqualTo: 'pending')
      .limit(1)
      .get();
  if (duplicates.docs.isNotEmpty) return;

  final farms = await db
      .collection('farms')
      .where('user_ref', isEqualTo: submittingUser)
      .limit(1)
      .get();
  await db.collection('reference_suggestions').add({
    'list_type': listType,
    'suggested_value': value,
    'normalized_value': normalized,
    'language': languageCode,
    'en': languageCode == 'en' ? value : '',
    'fr': languageCode == 'fr' ? value : '',
    'status': 'pending',
    'user_ref': submittingUser,
    'farm_ref': farms.docs.isEmpty ? null : farms.docs.first.reference,
    'created_at': FieldValue.serverTimestamp(),
  });
}
