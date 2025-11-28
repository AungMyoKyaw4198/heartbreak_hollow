import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ModulesRecord extends FirestoreRecord {
  ModulesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "badge" field.
  String? _badge;
  String get badge => _badge ?? '';
  bool hasBadge() => _badge != null;

  // "badge_id" field.
  DocumentReference? _badgeId;
  DocumentReference? get badgeId => _badgeId;
  bool hasBadgeId() => _badgeId != null;

  // "banner_image" field.
  String? _bannerImage;
  String get bannerImage => _bannerImage ?? '';
  bool hasBannerImage() => _bannerImage != null;

  // "module_icon" field.
  String? _moduleIcon;
  String get moduleIcon => _moduleIcon ?? '';
  bool hasModuleIcon() => _moduleIcon != null;

  // "number_of_lessons" field.
  int? _numberOfLessons;
  int get numberOfLessons => _numberOfLessons ?? 0;
  bool hasNumberOfLessons() => _numberOfLessons != null;

  // "number_of_mind_trials" field.
  int? _numberOfMindTrials;
  int get numberOfMindTrials => _numberOfMindTrials ?? 0;
  bool hasNumberOfMindTrials() => _numberOfMindTrials != null;

  // "number_of_oul_works" field.
  int? _numberOfOulWorks;
  int get numberOfOulWorks => _numberOfOulWorks ?? 0;
  bool hasNumberOfOulWorks() => _numberOfOulWorks != null;

  // "number_of_readings" field.
  int? _numberOfReadings;
  int get numberOfReadings => _numberOfReadings ?? 0;
  bool hasNumberOfReadings() => _numberOfReadings != null;

  // "number_of_spell_braking_ritual" field.
  int? _numberOfSpellBrakingRitual;
  int get numberOfSpellBrakingRitual => _numberOfSpellBrakingRitual ?? 0;
  bool hasNumberOfSpellBrakingRitual() => _numberOfSpellBrakingRitual != null;

  // "order" field.
  int? _order;
  int get order => _order ?? 0;
  bool hasOrder() => _order != null;

  // "introduction" field.
  String? _introduction;
  String get introduction => _introduction ?? '';
  bool hasIntroduction() => _introduction != null;

  // "pacing_recommendation" field.
  String? _pacingRecommendation;
  String get pacingRecommendation => _pacingRecommendation ?? '';
  bool hasPacingRecommendation() => _pacingRecommendation != null;

  // "suggested_pace" field.
  String? _suggestedPace;
  String get suggestedPace => _suggestedPace ?? '';
  bool hasSuggestedPace() => _suggestedPace != null;

  // "purpose" field.
  String? _purpose;
  String get purpose => _purpose ?? '';
  bool hasPurpose() => _purpose != null;

  // "ritual" field.
  String? _ritual;
  String get ritual => _ritual ?? '';
  bool hasRitual() => _ritual != null;

  // "short_intro" field.
  String? _shortIntro;
  String get shortIntro => _shortIntro ?? '';
  bool hasShortIntro() => _shortIntro != null;

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  bool hasTitle() => _title != null;

  // "lessons" field.
  List<DocumentReference>? _lessons;
  List<DocumentReference> get lessons => _lessons ?? const [];
  bool hasLessons() => _lessons != null;

  // "id" field.
  int? _id;
  int get id => _id ?? 0;
  bool hasId() => _id != null;

  // "short_intro_extra" field.
  String? _shortIntroExtra;
  String get shortIntroExtra => _shortIntroExtra ?? '';
  bool hasShortIntroExtra() => _shortIntroExtra != null;

  // "module_icon_2" field.
  String? _moduleIcon2;
  String get moduleIcon2 => _moduleIcon2 ?? '';
  bool hasModuleIcon2() => _moduleIcon2 != null;

  // "premium" field.
  bool? _premium;
  bool get premium => _premium ?? false;
  bool hasPremium() => _premium != null;

  void _initializeFields() {
    _badge = snapshotData['badge'] as String?;
    _badgeId = snapshotData['badge_id'] as DocumentReference?;
    _bannerImage = snapshotData['banner_image'] as String?;
    _moduleIcon = snapshotData['module_icon'] as String?;
    _numberOfLessons = castToType<int>(snapshotData['number_of_lessons']);
    _numberOfMindTrials =
        castToType<int>(snapshotData['number_of_mind_trials']);
    _numberOfOulWorks = castToType<int>(snapshotData['number_of_oul_works']);
    _numberOfReadings = castToType<int>(snapshotData['number_of_readings']);
    _numberOfSpellBrakingRitual =
        castToType<int>(snapshotData['number_of_spell_braking_ritual']);
    _order = castToType<int>(snapshotData['order']);
    _introduction = snapshotData['introduction'] as String?;
    _pacingRecommendation = snapshotData['pacing_recommendation'] as String?;
    _suggestedPace = snapshotData['suggested_pace'] as String?;
    _purpose = snapshotData['purpose'] as String?;
    _ritual = snapshotData['ritual'] as String?;
    _shortIntro = snapshotData['short_intro'] as String?;
    _title = snapshotData['title'] as String?;
    _lessons = getDataList(snapshotData['lessons']);
    _id = castToType<int>(snapshotData['id']);
    _shortIntroExtra = snapshotData['short_intro_extra'] as String?;
    _moduleIcon2 = snapshotData['module_icon_2'] as String?;
    _premium = snapshotData['premium'] as bool?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('modules');

  static Stream<ModulesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ModulesRecord.fromSnapshot(s));

  static Future<ModulesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ModulesRecord.fromSnapshot(s));

  static ModulesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ModulesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ModulesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ModulesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ModulesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ModulesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createModulesRecordData({
  String? badge,
  DocumentReference? badgeId,
  String? bannerImage,
  String? moduleIcon,
  int? numberOfLessons,
  int? numberOfMindTrials,
  int? numberOfOulWorks,
  int? numberOfReadings,
  int? numberOfSpellBrakingRitual,
  int? order,
  String? introduction,
  String? pacingRecommendation,
  String? suggestedPace,
  String? purpose,
  String? ritual,
  String? shortIntro,
  String? title,
  int? id,
  String? shortIntroExtra,
  String? moduleIcon2,
  bool? premium,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'badge': badge,
      'badge_id': badgeId,
      'banner_image': bannerImage,
      'module_icon': moduleIcon,
      'number_of_lessons': numberOfLessons,
      'number_of_mind_trials': numberOfMindTrials,
      'number_of_oul_works': numberOfOulWorks,
      'number_of_readings': numberOfReadings,
      'number_of_spell_braking_ritual': numberOfSpellBrakingRitual,
      'order': order,
      'introduction': introduction,
      'pacing_recommendation': pacingRecommendation,
      'suggested_pace': suggestedPace,
      'purpose': purpose,
      'ritual': ritual,
      'short_intro': shortIntro,
      'title': title,
      'id': id,
      'short_intro_extra': shortIntroExtra,
      'module_icon_2': moduleIcon2,
      'premium': premium,
    }.withoutNulls,
  );

  return firestoreData;
}

class ModulesRecordDocumentEquality implements Equality<ModulesRecord> {
  const ModulesRecordDocumentEquality();

  @override
  bool equals(ModulesRecord? e1, ModulesRecord? e2) {
    const listEquality = ListEquality();
    return e1?.badge == e2?.badge &&
        e1?.badgeId == e2?.badgeId &&
        e1?.bannerImage == e2?.bannerImage &&
        e1?.moduleIcon == e2?.moduleIcon &&
        e1?.numberOfLessons == e2?.numberOfLessons &&
        e1?.numberOfMindTrials == e2?.numberOfMindTrials &&
        e1?.numberOfOulWorks == e2?.numberOfOulWorks &&
        e1?.numberOfReadings == e2?.numberOfReadings &&
        e1?.numberOfSpellBrakingRitual == e2?.numberOfSpellBrakingRitual &&
        e1?.order == e2?.order &&
        e1?.introduction == e2?.introduction &&
        e1?.pacingRecommendation == e2?.pacingRecommendation &&
        e1?.suggestedPace == e2?.suggestedPace &&
        e1?.purpose == e2?.purpose &&
        e1?.ritual == e2?.ritual &&
        e1?.shortIntro == e2?.shortIntro &&
        e1?.title == e2?.title &&
        listEquality.equals(e1?.lessons, e2?.lessons) &&
        e1?.id == e2?.id &&
        e1?.shortIntroExtra == e2?.shortIntroExtra &&
        e1?.moduleIcon2 == e2?.moduleIcon2 &&
        e1?.premium == e2?.premium;
  }

  @override
  int hash(ModulesRecord? e) => const ListEquality().hash([
        e?.badge,
        e?.badgeId,
        e?.bannerImage,
        e?.moduleIcon,
        e?.numberOfLessons,
        e?.numberOfMindTrials,
        e?.numberOfOulWorks,
        e?.numberOfReadings,
        e?.numberOfSpellBrakingRitual,
        e?.order,
        e?.introduction,
        e?.pacingRecommendation,
        e?.suggestedPace,
        e?.purpose,
        e?.ritual,
        e?.shortIntro,
        e?.title,
        e?.lessons,
        e?.id,
        e?.shortIntroExtra,
        e?.moduleIcon2,
        e?.premium
      ]);

  @override
  bool isValidKey(Object? o) => o is ModulesRecord;
}
