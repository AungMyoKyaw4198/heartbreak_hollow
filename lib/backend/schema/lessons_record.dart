import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class LessonsRecord extends FirestoreRecord {
  LessonsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "banner_image" field.
  String? _bannerImage;
  String get bannerImage => _bannerImage ?? '';
  bool hasBannerImage() => _bannerImage != null;

  // "card_text" field.
  String? _cardText;
  String get cardText => _cardText ?? '';
  bool hasCardText() => _cardText != null;

  // "module_id" field.
  DocumentReference? _moduleId;
  DocumentReference? get moduleId => _moduleId;
  bool hasModuleId() => _moduleId != null;

  // "mystic_whisper" field.
  String? _mysticWhisper;
  String get mysticWhisper => _mysticWhisper ?? '';
  bool hasMysticWhisper() => _mysticWhisper != null;

  // "order" field.
  int? _order;
  int get order => _order ?? 0;
  bool hasOrder() => _order != null;

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  bool hasTitle() => _title != null;

  // "type" field.
  String? _type;
  String get type => _type ?? '';
  bool hasType() => _type != null;

  void _initializeFields() {
    _bannerImage = snapshotData['banner_image'] as String?;
    _cardText = snapshotData['card_text'] as String?;
    _moduleId = snapshotData['module_id'] as DocumentReference?;
    _mysticWhisper = snapshotData['mystic_whisper'] as String?;
    _order = castToType<int>(snapshotData['order']);
    _title = snapshotData['title'] as String?;
    _type = snapshotData['type'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('lessons');

  static Stream<LessonsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => LessonsRecord.fromSnapshot(s));

  static Future<LessonsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => LessonsRecord.fromSnapshot(s));

  static LessonsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      LessonsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static LessonsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      LessonsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'LessonsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is LessonsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createLessonsRecordData({
  String? bannerImage,
  String? cardText,
  DocumentReference? moduleId,
  String? mysticWhisper,
  int? order,
  String? title,
  String? type,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'banner_image': bannerImage,
      'card_text': cardText,
      'module_id': moduleId,
      'mystic_whisper': mysticWhisper,
      'order': order,
      'title': title,
      'type': type,
    }.withoutNulls,
  );

  return firestoreData;
}

class LessonsRecordDocumentEquality implements Equality<LessonsRecord> {
  const LessonsRecordDocumentEquality();

  @override
  bool equals(LessonsRecord? e1, LessonsRecord? e2) {
    return e1?.bannerImage == e2?.bannerImage &&
        e1?.cardText == e2?.cardText &&
        e1?.moduleId == e2?.moduleId &&
        e1?.mysticWhisper == e2?.mysticWhisper &&
        e1?.order == e2?.order &&
        e1?.title == e2?.title &&
        e1?.type == e2?.type;
  }

  @override
  int hash(LessonsRecord? e) => const ListEquality().hash([
        e?.bannerImage,
        e?.cardText,
        e?.moduleId,
        e?.mysticWhisper,
        e?.order,
        e?.title,
        e?.type
      ]);

  @override
  bool isValidKey(Object? o) => o is LessonsRecord;
}
