import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class RitualsRecord extends FirestoreRecord {
  RitualsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "banner_image" field.
  String? _bannerImage;
  String get bannerImage => _bannerImage ?? '';
  bool hasBannerImage() => _bannerImage != null;

  // "content" field.
  String? _content;
  String get content => _content ?? '';
  bool hasContent() => _content != null;

  // "lesson_id" field.
  DocumentReference? _lessonId;
  DocumentReference? get lessonId => _lessonId;
  bool hasLessonId() => _lessonId != null;

  // "module_id" field.
  DocumentReference? _moduleId;
  DocumentReference? get moduleId => _moduleId;
  bool hasModuleId() => _moduleId != null;

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  bool hasTitle() => _title != null;

  void _initializeFields() {
    _bannerImage = snapshotData['banner_image'] as String?;
    _content = snapshotData['content'] as String?;
    _lessonId = snapshotData['lesson_id'] as DocumentReference?;
    _moduleId = snapshotData['module_id'] as DocumentReference?;
    _title = snapshotData['title'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('rituals');

  static Stream<RitualsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => RitualsRecord.fromSnapshot(s));

  static Future<RitualsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => RitualsRecord.fromSnapshot(s));

  static RitualsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      RitualsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static RitualsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      RitualsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'RitualsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is RitualsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createRitualsRecordData({
  String? bannerImage,
  String? content,
  DocumentReference? lessonId,
  DocumentReference? moduleId,
  String? title,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'banner_image': bannerImage,
      'content': content,
      'lesson_id': lessonId,
      'module_id': moduleId,
      'title': title,
    }.withoutNulls,
  );

  return firestoreData;
}

class RitualsRecordDocumentEquality implements Equality<RitualsRecord> {
  const RitualsRecordDocumentEquality();

  @override
  bool equals(RitualsRecord? e1, RitualsRecord? e2) {
    return e1?.bannerImage == e2?.bannerImage &&
        e1?.content == e2?.content &&
        e1?.lessonId == e2?.lessonId &&
        e1?.moduleId == e2?.moduleId &&
        e1?.title == e2?.title;
  }

  @override
  int hash(RitualsRecord? e) => const ListEquality()
      .hash([e?.bannerImage, e?.content, e?.lessonId, e?.moduleId, e?.title]);

  @override
  bool isValidKey(Object? o) => o is RitualsRecord;
}
