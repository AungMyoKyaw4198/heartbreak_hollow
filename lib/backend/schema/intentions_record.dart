import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class IntentionsRecord extends FirestoreRecord {
  IntentionsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "id" field.
  int? _id;
  int get id => _id ?? 0;
  bool hasId() => _id != null;

  // "image_url" field.
  String? _imageUrl;
  String get imageUrl => _imageUrl ?? '';
  bool hasImageUrl() => _imageUrl != null;

  // "text" field.
  String? _text;
  String get text => _text ?? '';
  bool hasText() => _text != null;

  void _initializeFields() {
    _id = castToType<int>(snapshotData['id']);
    _imageUrl = snapshotData['image_url'] as String?;
    _text = snapshotData['text'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('intentions');

  static Stream<IntentionsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => IntentionsRecord.fromSnapshot(s));

  static Future<IntentionsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => IntentionsRecord.fromSnapshot(s));

  static IntentionsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      IntentionsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static IntentionsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      IntentionsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'IntentionsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is IntentionsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createIntentionsRecordData({
  int? id,
  String? imageUrl,
  String? text,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'id': id,
      'image_url': imageUrl,
      'text': text,
    }.withoutNulls,
  );

  return firestoreData;
}

class IntentionsRecordDocumentEquality implements Equality<IntentionsRecord> {
  const IntentionsRecordDocumentEquality();

  @override
  bool equals(IntentionsRecord? e1, IntentionsRecord? e2) {
    return e1?.id == e2?.id &&
        e1?.imageUrl == e2?.imageUrl &&
        e1?.text == e2?.text;
  }

  @override
  int hash(IntentionsRecord? e) =>
      const ListEquality().hash([e?.id, e?.imageUrl, e?.text]);

  @override
  bool isValidKey(Object? o) => o is IntentionsRecord;
}
