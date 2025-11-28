import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ReadingsRecord extends FirestoreRecord {
  ReadingsRecord._(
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

  // "created_at" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "end_of_reading_message" field.
  String? _endOfReadingMessage;
  String get endOfReadingMessage => _endOfReadingMessage ?? '';
  bool hasEndOfReadingMessage() => _endOfReadingMessage != null;

  // "module_id" field.
  DocumentReference? _moduleId;
  DocumentReference? get moduleId => _moduleId;
  bool hasModuleId() => _moduleId != null;

  // "lesson_id" field.
  DocumentReference? _lessonId;
  DocumentReference? get lessonId => _lessonId;
  bool hasLessonId() => _lessonId != null;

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

  // "premium" field.
  bool? _premium;
  bool get premium => _premium ?? false;
  bool hasPremium() => _premium != null;

  // "info" field.
  String? _info;
  String get info => _info ?? '';
  bool hasInfo() => _info != null;

  // "is_final_reading" field.
  bool? _isFinalReading;
  bool get isFinalReading => _isFinalReading ?? false;
  bool hasIsFinalReading() => _isFinalReading != null;

  // "is_final_reading_lesson" field.
  bool? _isFinalReadingLesson;
  bool get isFinalReadingLesson => _isFinalReadingLesson ?? false;
  bool hasIsFinalReadingLesson() => _isFinalReadingLesson != null;

  void _initializeFields() {
    _bannerImage = snapshotData['banner_image'] as String?;
    _content = snapshotData['content'] as String?;
    _createdAt = snapshotData['created_at'] as DateTime?;
    _endOfReadingMessage = snapshotData['end_of_reading_message'] as String?;
    _moduleId = snapshotData['module_id'] as DocumentReference?;
    _lessonId = snapshotData['lesson_id'] as DocumentReference?;
    _mysticWhisper = snapshotData['mystic_whisper'] as String?;
    _order = castToType<int>(snapshotData['order']);
    _title = snapshotData['title'] as String?;
    _premium = snapshotData['premium'] as bool?;
    _info = snapshotData['info'] as String?;
    _isFinalReading = snapshotData['is_final_reading'] as bool?;
    _isFinalReadingLesson = snapshotData['is_final_reading_lesson'] as bool?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('readings');

  static Stream<ReadingsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ReadingsRecord.fromSnapshot(s));

  static Future<ReadingsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ReadingsRecord.fromSnapshot(s));

  static ReadingsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ReadingsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ReadingsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ReadingsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ReadingsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ReadingsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createReadingsRecordData({
  String? bannerImage,
  String? content,
  DateTime? createdAt,
  String? endOfReadingMessage,
  DocumentReference? moduleId,
  DocumentReference? lessonId,
  String? mysticWhisper,
  int? order,
  String? title,
  bool? premium,
  String? info,
  bool? isFinalReading,
  bool? isFinalReadingLesson,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'banner_image': bannerImage,
      'content': content,
      'created_at': createdAt,
      'end_of_reading_message': endOfReadingMessage,
      'module_id': moduleId,
      'lesson_id': lessonId,
      'mystic_whisper': mysticWhisper,
      'order': order,
      'title': title,
      'premium': premium,
      'info': info,
      'is_final_reading': isFinalReading,
      'is_final_reading_lesson': isFinalReadingLesson,
    }.withoutNulls,
  );

  return firestoreData;
}

class ReadingsRecordDocumentEquality implements Equality<ReadingsRecord> {
  const ReadingsRecordDocumentEquality();

  @override
  bool equals(ReadingsRecord? e1, ReadingsRecord? e2) {
    return e1?.bannerImage == e2?.bannerImage &&
        e1?.content == e2?.content &&
        e1?.createdAt == e2?.createdAt &&
        e1?.endOfReadingMessage == e2?.endOfReadingMessage &&
        e1?.moduleId == e2?.moduleId &&
        e1?.lessonId == e2?.lessonId &&
        e1?.mysticWhisper == e2?.mysticWhisper &&
        e1?.order == e2?.order &&
        e1?.title == e2?.title &&
        e1?.premium == e2?.premium &&
        e1?.info == e2?.info &&
        e1?.isFinalReading == e2?.isFinalReading &&
        e1?.isFinalReadingLesson == e2?.isFinalReadingLesson;
  }

  @override
  int hash(ReadingsRecord? e) => const ListEquality().hash([
        e?.bannerImage,
        e?.content,
        e?.createdAt,
        e?.endOfReadingMessage,
        e?.moduleId,
        e?.lessonId,
        e?.mysticWhisper,
        e?.order,
        e?.title,
        e?.premium,
        e?.info,
        e?.isFinalReading,
        e?.isFinalReadingLesson
      ]);

  @override
  bool isValidKey(Object? o) => o is ReadingsRecord;
}
