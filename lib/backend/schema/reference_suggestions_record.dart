import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Collection reference_suggestions
class ReferenceSuggestionsRecord extends FirestoreRecord {
  ReferenceSuggestionsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "list_type" field.
  String? _listType;
  String get listType => _listType ?? '';
  bool hasListType() => _listType != null;

  // "suggested_value" field.
  String? _suggestedValue;
  String get suggestedValue => _suggestedValue ?? '';
  bool hasSuggestedValue() => _suggestedValue != null;

  // "normalized_value" field.
  String? _normalizedValue;
  String get normalizedValue => _normalizedValue ?? '';
  bool hasNormalizedValue() => _normalizedValue != null;

  // "language" field.
  String? _language;
  String get language => _language ?? '';
  bool hasLanguage() => _language != null;

  // "en" field.
  String? _en;
  String get en => _en ?? '';
  bool hasEn() => _en != null;

  // "fr" field.
  String? _fr;
  String get fr => _fr ?? '';
  bool hasFr() => _fr != null;

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  // "user_ref" field.
  DocumentReference? _userRef;
  DocumentReference? get userRef => _userRef;
  bool hasUserRef() => _userRef != null;

  // "farm_ref" field.
  DocumentReference? _farmRef;
  DocumentReference? get farmRef => _farmRef;
  bool hasFarmRef() => _farmRef != null;

  // "created_at" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  void _initializeFields() {
    _listType = snapshotData['list_type'] as String?;
    _suggestedValue = snapshotData['suggested_value'] as String?;
    _normalizedValue = snapshotData['normalized_value'] as String?;
    _language = snapshotData['language'] as String?;
    _en = snapshotData['en'] as String?;
    _fr = snapshotData['fr'] as String?;
    _status = snapshotData['status'] as String?;
    _userRef = snapshotData['user_ref'] as DocumentReference?;
    _farmRef = snapshotData['farm_ref'] as DocumentReference?;
    _createdAt = snapshotData['created_at'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('reference_suggestions');

  static Stream<ReferenceSuggestionsRecord> getDocument(
          DocumentReference ref) =>
      ref.snapshots().map((s) => ReferenceSuggestionsRecord.fromSnapshot(s));

  static Future<ReferenceSuggestionsRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => ReferenceSuggestionsRecord.fromSnapshot(s));

  static ReferenceSuggestionsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ReferenceSuggestionsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ReferenceSuggestionsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ReferenceSuggestionsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ReferenceSuggestionsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ReferenceSuggestionsRecord &&
      reference.path == other.reference.path;
}

Map<String, dynamic> createReferenceSuggestionsRecordData({
  String? listType,
  String? suggestedValue,
  String? normalizedValue,
  String? language,
  String? en,
  String? fr,
  String? status,
  DocumentReference? userRef,
  DocumentReference? farmRef,
  DateTime? createdAt,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'list_type': listType,
      'suggested_value': suggestedValue,
      'normalized_value': normalizedValue,
      'language': language,
      'en': en,
      'fr': fr,
      'status': status,
      'user_ref': userRef,
      'farm_ref': farmRef,
      'created_at': createdAt,
    }.withoutNulls,
  );

  return firestoreData;
}

class ReferenceSuggestionsRecordDocumentEquality
    implements Equality<ReferenceSuggestionsRecord> {
  const ReferenceSuggestionsRecordDocumentEquality();

  @override
  bool equals(ReferenceSuggestionsRecord? e1, ReferenceSuggestionsRecord? e2) {
    return e1?.listType == e2?.listType &&
        e1?.suggestedValue == e2?.suggestedValue &&
        e1?.normalizedValue == e2?.normalizedValue &&
        e1?.language == e2?.language &&
        e1?.en == e2?.en &&
        e1?.fr == e2?.fr &&
        e1?.status == e2?.status &&
        e1?.userRef == e2?.userRef &&
        e1?.farmRef == e2?.farmRef &&
        e1?.createdAt == e2?.createdAt;
  }

  @override
  int hash(ReferenceSuggestionsRecord? e) => const ListEquality().hash([
        e?.listType,
        e?.suggestedValue,
        e?.normalizedValue,
        e?.language,
        e?.en,
        e?.fr,
        e?.status,
        e?.userRef,
        e?.farmRef,
        e?.createdAt
      ]);

  @override
  bool isValidKey(Object? o) => o is ReferenceSuggestionsRecord;
}
