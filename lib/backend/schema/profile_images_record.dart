import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ProfileImagesRecord extends FirestoreRecord {
  ProfileImagesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "profileUrl" field.
  String? _profileUrl;
  String get profileUrl => _profileUrl ?? '';
  bool hasProfileUrl() => _profileUrl != null;

  void _initializeFields() {
    _profileUrl = snapshotData['profileUrl'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('profileImages');

  static Stream<ProfileImagesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ProfileImagesRecord.fromSnapshot(s));

  static Future<ProfileImagesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ProfileImagesRecord.fromSnapshot(s));

  static ProfileImagesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ProfileImagesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ProfileImagesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ProfileImagesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ProfileImagesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ProfileImagesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createProfileImagesRecordData({
  String? profileUrl,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'profileUrl': profileUrl,
    }.withoutNulls,
  );

  return firestoreData;
}

class ProfileImagesRecordDocumentEquality
    implements Equality<ProfileImagesRecord> {
  const ProfileImagesRecordDocumentEquality();

  @override
  bool equals(ProfileImagesRecord? e1, ProfileImagesRecord? e2) {
    return e1?.profileUrl == e2?.profileUrl;
  }

  @override
  int hash(ProfileImagesRecord? e) =>
      const ListEquality().hash([e?.profileUrl]);

  @override
  bool isValidKey(Object? o) => o is ProfileImagesRecord;
}
