import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class BossesRecord extends FirestoreRecord {
  BossesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "id" field.
  String? _id;
  String get id => _id ?? '';
  bool hasId() => _id != null;

  // "impact" field.
  String? _impact;
  String get impact => _impact ?? '';
  bool hasImpact() => _impact != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "sub_heading" field.
  String? _subHeading;
  String get subHeading => _subHeading ?? '';
  bool hasSubHeading() => _subHeading != null;

  // "image_url" field.
  String? _imageUrl;
  String get imageUrl => _imageUrl ?? '';
  bool hasImageUrl() => _imageUrl != null;

  void _initializeFields() {
    _description = snapshotData['description'] as String?;
    _id = snapshotData['id'] as String?;
    _impact = snapshotData['impact'] as String?;
    _name = snapshotData['name'] as String?;
    _subHeading = snapshotData['sub_heading'] as String?;
    _imageUrl = snapshotData['image_url'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('bosses');

  static Stream<BossesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => BossesRecord.fromSnapshot(s));

  static Future<BossesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => BossesRecord.fromSnapshot(s));

  static BossesRecord fromSnapshot(DocumentSnapshot snapshot) => BossesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static BossesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      BossesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'BossesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is BossesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createBossesRecordData({
  String? description,
  String? id,
  String? impact,
  String? name,
  String? subHeading,
  String? imageUrl,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'description': description,
      'id': id,
      'impact': impact,
      'name': name,
      'sub_heading': subHeading,
      'image_url': imageUrl,
    }.withoutNulls,
  );

  return firestoreData;
}

class BossesRecordDocumentEquality implements Equality<BossesRecord> {
  const BossesRecordDocumentEquality();

  @override
  bool equals(BossesRecord? e1, BossesRecord? e2) {
    return e1?.description == e2?.description &&
        e1?.id == e2?.id &&
        e1?.impact == e2?.impact &&
        e1?.name == e2?.name &&
        e1?.subHeading == e2?.subHeading &&
        e1?.imageUrl == e2?.imageUrl;
  }

  @override
  int hash(BossesRecord? e) => const ListEquality().hash(
      [e?.description, e?.id, e?.impact, e?.name, e?.subHeading, e?.imageUrl]);

  @override
  bool isValidKey(Object? o) => o is BossesRecord;
}
