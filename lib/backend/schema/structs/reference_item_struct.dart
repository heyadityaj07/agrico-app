// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ReferenceItemStruct extends FFFirebaseStruct {
  ReferenceItemStruct({
    String? id,
    String? en,
    String? fr,
    String? group,
    int? order,
    bool? isActive,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _id = id,
        _en = en,
        _fr = fr,
        _group = group,
        _order = order,
        _isActive = isActive,
        super(firestoreUtilData);

  // "id" field.
  String? _id;
  String get id => _id ?? '';
  set id(String? val) => _id = val;

  bool hasId() => _id != null;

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

  // "group" field.
  String? _group;
  String get group => _group ?? '';
  set group(String? val) => _group = val;

  bool hasGroup() => _group != null;

  // "order" field.
  int? _order;
  int get order => _order ?? 0;
  set order(int? val) => _order = val;

  bool hasOrder() => _order != null;

  // "is_active" field.
  bool? _isActive;
  bool get isActive => _isActive ?? true;
  set isActive(bool? val) => _isActive = val;

  bool hasIsActive() => _isActive != null;

  String localizedLabel(String languageCode) =>
      languageCode.toLowerCase().startsWith('fr')
          ? (fr.isNotEmpty ? fr : en)
          : (en.isNotEmpty ? en : fr);

  static ReferenceItemStruct fromMap(Map<String, dynamic> data) =>
      ReferenceItemStruct(
        id: data['id'] as String?,
        en: data['en'] as String?,
        fr: data['fr'] as String?,
        group: data['group'] as String?,
        order: castToType<int>(data['order']),
        isActive: data['is_active'] as bool? ?? data['isActive'] as bool?,
      );

  static ReferenceItemStruct? maybeFromMap(dynamic data) => data is Map
      ? ReferenceItemStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'en': _en,
        'fr': _fr,
        'group': _group,
        'order': _order,
        'is_active': _isActive,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(_id, ParamType.String),
        'en': serializeParam(_en, ParamType.String),
        'fr': serializeParam(_fr, ParamType.String),
        'group': serializeParam(_group, ParamType.String),
        'order': serializeParam(_order, ParamType.int),
        'is_active': serializeParam(_isActive, ParamType.bool),
      }.withoutNulls;

  static ReferenceItemStruct fromSerializableMap(Map<String, dynamic> data) =>
      ReferenceItemStruct(
        id: deserializeParam(data['id'], ParamType.String, false),
        en: deserializeParam(data['en'], ParamType.String, false),
        fr: deserializeParam(data['fr'], ParamType.String, false),
        group: deserializeParam(data['group'], ParamType.String, false),
        order: deserializeParam(data['order'], ParamType.int, false),
        isActive: deserializeParam(data['is_active'], ParamType.bool, false),
      );

  @override
  String toString() => 'ReferenceItemStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ReferenceItemStruct &&
        id == other.id &&
        en == other.en &&
        fr == other.fr &&
        group == other.group &&
        order == other.order &&
        isActive == other.isActive;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([id, en, fr, group, order, isActive]);
}

ReferenceItemStruct createReferenceItemStruct({
  String? id,
  String? en,
  String? fr,
  String? group,
  int? order,
  bool? isActive,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ReferenceItemStruct(
      id: id,
      en: en,
      fr: fr,
      group: group,
      order: order,
      isActive: isActive,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );
