import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UsersRecord extends FirestoreRecord {
  UsersRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "display_name" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  // "photo_url" field.
  String? _photoUrl;
  String get photoUrl => _photoUrl ?? '';
  bool hasPhotoUrl() => _photoUrl != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  // "selected_intention" field.
  DocumentReference? _selectedIntention;
  DocumentReference? get selectedIntention => _selectedIntention;
  bool hasSelectedIntention() => _selectedIntention != null;

  // "selected_boss" field.
  DocumentReference? _selectedBoss;
  DocumentReference? get selectedBoss => _selectedBoss;
  bool hasSelectedBoss() => _selectedBoss != null;

  // "last_read_module_id" field.
  DocumentReference? _lastReadModuleId;
  DocumentReference? get lastReadModuleId => _lastReadModuleId;
  bool hasLastReadModuleId() => _lastReadModuleId != null;

  // "last_read_lesson_id" field.
  DocumentReference? _lastReadLessonId;
  DocumentReference? get lastReadLessonId => _lastReadLessonId;
  bool hasLastReadLessonId() => _lastReadLessonId != null;

  // "last_read_reading_id" field.
  DocumentReference? _lastReadReadingId;
  DocumentReference? get lastReadReadingId => _lastReadReadingId;
  bool hasLastReadReadingId() => _lastReadReadingId != null;

  // "last_read_datetime" field.
  DateTime? _lastReadDatetime;
  DateTime? get lastReadDatetime => _lastReadDatetime;
  bool hasLastReadDatetime() => _lastReadDatetime != null;

  // "finished_modules" field.
  List<DocumentReference>? _finishedModules;
  List<DocumentReference> get finishedModules => _finishedModules ?? const [];
  bool hasFinishedModules() => _finishedModules != null;

  // "finished_lessons" field.
  List<DocumentReference>? _finishedLessons;
  List<DocumentReference> get finishedLessons => _finishedLessons ?? const [];
  bool hasFinishedLessons() => _finishedLessons != null;

  // "finished_readings" field.
  List<DocumentReference>? _finishedReadings;
  List<DocumentReference> get finishedReadings => _finishedReadings ?? const [];
  bool hasFinishedReadings() => _finishedReadings != null;

  // "is_vip_user" field.
  bool? _isVipUser;
  bool get isVipUser => _isVipUser ?? false;
  bool hasIsVipUser() => _isVipUser != null;

  // "last_open_date" field.
  DateTime? _lastOpenDate;
  DateTime? get lastOpenDate => _lastOpenDate;
  bool hasLastOpenDate() => _lastOpenDate != null;

  // "noti" field.
  List<NotificationStruct>? _noti;
  List<NotificationStruct> get noti => _noti ?? const [];
  bool hasNoti() => _noti != null;

  void _initializeFields() {
    _email = snapshotData['email'] as String?;
    _displayName = snapshotData['display_name'] as String?;
    _photoUrl = snapshotData['photo_url'] as String?;
    _uid = snapshotData['uid'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _phoneNumber = snapshotData['phone_number'] as String?;
    _selectedIntention =
        snapshotData['selected_intention'] as DocumentReference?;
    _selectedBoss = snapshotData['selected_boss'] as DocumentReference?;
    _lastReadModuleId =
        snapshotData['last_read_module_id'] as DocumentReference?;
    _lastReadLessonId =
        snapshotData['last_read_lesson_id'] as DocumentReference?;
    _lastReadReadingId =
        snapshotData['last_read_reading_id'] as DocumentReference?;
    _lastReadDatetime = snapshotData['last_read_datetime'] as DateTime?;
    _finishedModules = getDataList(snapshotData['finished_modules']);
    _finishedLessons = getDataList(snapshotData['finished_lessons']);
    _finishedReadings = getDataList(snapshotData['finished_readings']);
    _isVipUser = snapshotData['is_vip_user'] as bool?;
    _lastOpenDate = snapshotData['last_open_date'] as DateTime?;
    _noti = getStructList(
      snapshotData['noti'],
      NotificationStruct.fromMap,
    );
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('users');

  static Stream<UsersRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UsersRecord.fromSnapshot(s));

  static Future<UsersRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UsersRecord.fromSnapshot(s));

  static UsersRecord fromSnapshot(DocumentSnapshot snapshot) => UsersRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UsersRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UsersRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UsersRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UsersRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createUsersRecordData({
  String? email,
  String? displayName,
  String? photoUrl,
  String? uid,
  DateTime? createdTime,
  String? phoneNumber,
  DocumentReference? selectedIntention,
  DocumentReference? selectedBoss,
  DocumentReference? lastReadModuleId,
  DocumentReference? lastReadLessonId,
  DocumentReference? lastReadReadingId,
  DateTime? lastReadDatetime,
  bool? isVipUser,
  DateTime? lastOpenDate,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'email': email,
      'display_name': displayName,
      'photo_url': photoUrl,
      'uid': uid,
      'created_time': createdTime,
      'phone_number': phoneNumber,
      'selected_intention': selectedIntention,
      'selected_boss': selectedBoss,
      'last_read_module_id': lastReadModuleId,
      'last_read_lesson_id': lastReadLessonId,
      'last_read_reading_id': lastReadReadingId,
      'last_read_datetime': lastReadDatetime,
      'is_vip_user': isVipUser,
      'last_open_date': lastOpenDate,
    }.withoutNulls,
  );

  return firestoreData;
}

class UsersRecordDocumentEquality implements Equality<UsersRecord> {
  const UsersRecordDocumentEquality();

  @override
  bool equals(UsersRecord? e1, UsersRecord? e2) {
    const listEquality = ListEquality();
    return e1?.email == e2?.email &&
        e1?.displayName == e2?.displayName &&
        e1?.photoUrl == e2?.photoUrl &&
        e1?.uid == e2?.uid &&
        e1?.createdTime == e2?.createdTime &&
        e1?.phoneNumber == e2?.phoneNumber &&
        e1?.selectedIntention == e2?.selectedIntention &&
        e1?.selectedBoss == e2?.selectedBoss &&
        e1?.lastReadModuleId == e2?.lastReadModuleId &&
        e1?.lastReadLessonId == e2?.lastReadLessonId &&
        e1?.lastReadReadingId == e2?.lastReadReadingId &&
        e1?.lastReadDatetime == e2?.lastReadDatetime &&
        listEquality.equals(e1?.finishedModules, e2?.finishedModules) &&
        listEquality.equals(e1?.finishedLessons, e2?.finishedLessons) &&
        listEquality.equals(e1?.finishedReadings, e2?.finishedReadings) &&
        e1?.isVipUser == e2?.isVipUser &&
        e1?.lastOpenDate == e2?.lastOpenDate &&
        listEquality.equals(e1?.noti, e2?.noti);
  }

  @override
  int hash(UsersRecord? e) => const ListEquality().hash([
        e?.email,
        e?.displayName,
        e?.photoUrl,
        e?.uid,
        e?.createdTime,
        e?.phoneNumber,
        e?.selectedIntention,
        e?.selectedBoss,
        e?.lastReadModuleId,
        e?.lastReadLessonId,
        e?.lastReadReadingId,
        e?.lastReadDatetime,
        e?.finishedModules,
        e?.finishedLessons,
        e?.finishedReadings,
        e?.isVipUser,
        e?.lastOpenDate,
        e?.noti
      ]);

  @override
  bool isValidKey(Object? o) => o is UsersRecord;
}
