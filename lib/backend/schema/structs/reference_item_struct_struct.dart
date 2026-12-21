// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ReferenceItemStructStruct extends FFFirebaseStruct {
  ReferenceItemStructStruct({
    String? en,
    String? fr,
    String? id,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _en = en,
        _fr = fr,
        _id = id,
        super(firestoreUtilData);

  // "en" field.
  String? _en;
  String get en => _en ?? '';
  set en(String? val) => _en = val;

  bool hasEn() => _en != null;

  // "fr" field.
  String? _fr;
  String get fr => _fr ?? '';
  set fr(String? val) => _fr = val;

  bool hasFr() => _fr != null;

  // "id" field.
  String? _id;
  String get id => _id ?? '';
  set id(String? val) => _id = val;

  bool hasId() => _id != null;

  static ReferenceItemStructStruct fromMap(Map<String, dynamic> data) =>
      ReferenceItemStructStruct(
        en: data['en'] as String?,
        fr: data['fr'] as String?,
        id: data['id'] as String?,
      );

  static ReferenceItemStructStruct? maybeFromMap(dynamic data) => data is Map
      ? ReferenceItemStructStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'en': _en,
        'fr': _fr,
        'id': _id,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'en': serializeParam(
          _en,
          ParamType.String,
        ),
        'fr': serializeParam(
          _fr,
          ParamType.String,
        ),
        'id': serializeParam(
          _id,
          ParamType.String,
        ),
      }.withoutNulls;

  static ReferenceItemStructStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      ReferenceItemStructStruct(
        en: deserializeParam(
          data['en'],
          ParamType.String,
          false,
        ),
        fr: deserializeParam(
          data['fr'],
          ParamType.String,
          false,
        ),
        id: deserializeParam(
          data['id'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'ReferenceItemStructStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ReferenceItemStructStruct &&
        en == other.en &&
        fr == other.fr &&
        id == other.id;
  }

  @override
  int get hashCode => const ListEquality().hash([en, fr, id]);
}

ReferenceItemStructStruct createReferenceItemStructStruct({
  String? en,
  String? fr,
  String? id,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ReferenceItemStructStruct(
      en: en,
      fr: fr,
      id: id,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ReferenceItemStructStruct? updateReferenceItemStructStruct(
  ReferenceItemStructStruct? referenceItemStruct, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    referenceItemStruct
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addReferenceItemStructStructData(
  Map<String, dynamic> firestoreData,
  ReferenceItemStructStruct? referenceItemStruct,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (referenceItemStruct == null) {
    return;
  }
  if (referenceItemStruct.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && referenceItemStruct.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final referenceItemStructData =
      getReferenceItemStructFirestoreData(referenceItemStruct, forFieldValue);
  final nestedData =
      referenceItemStructData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields =
      referenceItemStruct.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getReferenceItemStructFirestoreData(
  ReferenceItemStructStruct? referenceItemStruct, [
  bool forFieldValue = false,
]) {
  if (referenceItemStruct == null) {
    return {};
  }
  final firestoreData = mapToFirestore(referenceItemStruct.toMap());

  // Add any Firestore field values
  mapToFirestore(referenceItemStruct.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getReferenceItemStructListFirestoreData(
  List<ReferenceItemStructStruct>? referenceItemStructs,
) =>
    referenceItemStructs
        ?.map((e) => getReferenceItemStructFirestoreData(e, true))
        .toList() ??
    [];
