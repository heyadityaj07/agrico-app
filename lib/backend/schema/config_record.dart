import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ConfigRecord extends FirestoreRecord {
  ConfigRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "platform_fee" field.
  double? _platformFee;
  double get platformFee => _platformFee ?? 0.0;
  bool hasPlatformFee() => _platformFee != null;

  // "weight_product_deposit" field.
  double? _weightProductDeposit;
  double get weightProductDeposit => _weightProductDeposit ?? 0.0;
  bool hasWeightProductDeposit() => _weightProductDeposit != null;

  // "platform_fee_cap" field.
  double? _platformFeeCap;
  double get platformFeeCap => _platformFeeCap ?? 0.0;
  bool hasPlatformFeeCap() => _platformFeeCap != null;

  // "farm_types" field.
  List<ReferenceItemStructStruct>? _farmTypes;
  List<ReferenceItemStructStruct> get farmTypes => _farmTypes ?? const [];
  bool hasFarmTypes() => _farmTypes != null;

  // "farm_practices" field.
  List<ReferenceItemStructStruct>? _farmPractices;
  List<ReferenceItemStructStruct> get farmPractices =>
      _farmPractices ?? const [];
  bool hasFarmPractices() => _farmPractices != null;

  // "farm_specialties" field.
  List<ReferenceItemStructStruct>? _farmSpecialties;
  List<ReferenceItemStructStruct> get farmSpecialties =>
      _farmSpecialties ?? const [];
  bool hasFarmSpecialties() => _farmSpecialties != null;

  void _initializeFields() {
    _platformFee = castToType<double>(snapshotData['platform_fee']);
    _weightProductDeposit =
        castToType<double>(snapshotData['weight_product_deposit']);
    _platformFeeCap = castToType<double>(snapshotData['platform_fee_cap']);
    _farmTypes = getStructList(
      snapshotData['farm_types'],
      ReferenceItemStructStruct.fromMap,
    );
    _farmPractices = getStructList(
      snapshotData['farm_practices'],
      ReferenceItemStructStruct.fromMap,
    );
    _farmSpecialties = getStructList(
      snapshotData['farm_specialties'],
      ReferenceItemStructStruct.fromMap,
    );
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('config');

  static Stream<ConfigRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ConfigRecord.fromSnapshot(s));

  static Future<ConfigRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ConfigRecord.fromSnapshot(s));

  static ConfigRecord fromSnapshot(DocumentSnapshot snapshot) => ConfigRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ConfigRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ConfigRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ConfigRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ConfigRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createConfigRecordData({
  double? platformFee,
  double? weightProductDeposit,
  double? platformFeeCap,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'platform_fee': platformFee,
      'weight_product_deposit': weightProductDeposit,
      'platform_fee_cap': platformFeeCap,
    }.withoutNulls,
  );

  return firestoreData;
}

class ConfigRecordDocumentEquality implements Equality<ConfigRecord> {
  const ConfigRecordDocumentEquality();

  @override
  bool equals(ConfigRecord? e1, ConfigRecord? e2) {
    const listEquality = ListEquality();
    return e1?.platformFee == e2?.platformFee &&
        e1?.weightProductDeposit == e2?.weightProductDeposit &&
        e1?.platformFeeCap == e2?.platformFeeCap &&
        listEquality.equals(e1?.farmTypes, e2?.farmTypes) &&
        listEquality.equals(e1?.farmPractices, e2?.farmPractices) &&
        listEquality.equals(e1?.farmSpecialties, e2?.farmSpecialties);
  }

  @override
  int hash(ConfigRecord? e) => const ListEquality().hash([
        e?.platformFee,
        e?.weightProductDeposit,
        e?.platformFeeCap,
        const ListEquality().hash(e?.farmTypes),
        const ListEquality().hash(e?.farmPractices),
        const ListEquality().hash(e?.farmSpecialties)
      ]);

  @override
  bool isValidKey(Object? o) => o is ConfigRecord;
}
