import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/backend/schema/structs/index.dart';
import '/auth/firebase_auth/auth_util.dart';

DocumentReference? getNextReadingPath(DocumentReference? currentReading) {
  if (currentReading == null) {
    return FirebaseFirestore.instance.collection('readings').doc('reading-111');
  }
  String currentReadingId = currentReading.id;
  // Example: reading-321
  final id = currentReadingId.replaceAll("reading-", "");

  if (id.length != 3) {
    print('Invalid reading format');
    return null;
  }

  int module = int.tryParse(id[0]) ?? 0;
  int lesson = int.tryParse(id[1]) ?? 0;
  int reading = int.tryParse(id[2]) ?? 0;

  if (module == 0 || lesson == 0 || reading == 0) {
    return null;
  }

  // Reading map: [module][lesson] = total readings
  final Map<int, List<int>> moduleLessonReadingMap = {
    1: [3, 4, 3, 3, 4],
    2: [5, 4, 4, 4, 4, 5],
    3: [3, 5, 3, 3, 5, 5],
    4: [3, 4, 3, 4, 5, 4],
    5: [4, 4, 4, 4, 3],
    6: [3, 4, 3, 3, 4, 5],
    7: [3, 5, 5, 5, 5, 5],
  };

  final lessons = moduleLessonReadingMap[module];
  if (lessons == null) return null;

  // Check if current reading is not the last in lesson
  if (reading < lessons[lesson - 1]) {
    reading += 1;
  } else {
    // Move to next lesson
    lesson += 1;
    reading = 1;

    // If lesson exceeds module
    if (lesson > lessons.length) {
      module += 1;
      lesson = 1;
      reading = 1;

      if (!moduleLessonReadingMap.containsKey(module)) {
        return null; // No next reading, end of course
      }
    }
  }

  final nextId = "reading-${module}${lesson}${reading}";
  return FirebaseFirestore.instance.collection('readings').doc(nextId);
}

int getModuleCompletionPercentage(
  DocumentReference? lastReadModuleId,
  List<DocumentReference>? finishedReadings,
) {
  if (lastReadModuleId == null || finishedReadings == null) {
    return 0;
  }

  // Extract module number from document ID, e.g., "module-1" → "1"
  final moduleIdString = lastReadModuleId.id.replaceAll("module-", "");
  if (moduleIdString.isEmpty) return 0;

  // Map of readings per lesson for each module
  final Map<String, List<int>> moduleLessonReadingMap = {
    "1": [3, 4, 3, 3, 4],
    "2": [5, 4, 4, 4, 4, 5],
    "3": [3, 5, 3, 3, 5, 5],
    "4": [3, 4, 3, 4, 5, 4],
    "5": [4, 4, 4, 4, 3],
    "6": [3, 4, 3, 3, 4, 5],
    "7": [3, 5, 5, 5, 5, 5],
  };

  final lessons = moduleLessonReadingMap[moduleIdString];
  if (lessons == null) return 0;

  final totalReadingsInModule = lessons.reduce((a, b) => a + b);

  int completedCount = 0;

  for (final doc in finishedReadings) {
    final id = doc.id.replaceAll("reading-", "");

    if (id.length == 3 && id[0] == moduleIdString) {
      completedCount++;
    }
  }

  if (totalReadingsInModule == 0) return 0;

  final percent = (completedCount * 100 ~/ totalReadingsInModule);

  return percent;
}

int getLessonCompletionPercentage(
  DocumentReference lessonId,
  List<DocumentReference>? finishedReadings,
) {
  if (finishedReadings == null) {
    return 0;
  }

  final lessonIdString = lessonId.id.replaceAll("lesson-", "");
  if (lessonIdString.length != 2) return 0;

  final module = lessonIdString[0];
  final lesson = lessonIdString[1];

  final moduleId = module;
  final lessonIndex = int.tryParse(lesson);
  if (lessonIndex == null) return 0;

  // Map: [module][lesson] = total readings
  final Map<String, List<int>> moduleLessonReadingMap = {
    "1": [3, 4, 3, 3, 4],
    "2": [5, 4, 4, 4, 4, 5],
    "3": [3, 5, 3, 3, 5, 5],
    "4": [3, 4, 3, 4, 5, 4],
    "5": [4, 4, 4, 4, 3],
    "6": [3, 4, 3, 3, 4, 5],
    "7": [3, 5, 5, 5, 5, 5],
  };

  final lessonList = moduleLessonReadingMap[moduleId];
  if (lessonList == null || lessonIndex > lessonList.length) return 0;

  final totalReadings = lessonList[lessonIndex - 1];

  // Count completed readings in this lesson
  int completedCount = 0;

  for (final doc in finishedReadings) {
    final id = doc.id.replaceAll("reading-", "");

    if (id.length != 3) continue;

    if (id[0] == moduleId && id[1] == lesson) {
      completedCount++;
    }
  }

  if (totalReadings == 0) return 0;

  final percent = (completedCount * 100 ~/ totalReadings);

  return percent;
}

bool canAccessModule(
  DocumentReference moduleRef,
  List<DocumentReference> finishedModules,
  bool isVipUser,
  DocumentReference nextReadingPathModuleId,
) {
  /// VIP users can access all modules
  if (isVipUser) {
    return true;
  }

  /// Null checks
  if (moduleRef == null) return false;

  /// If module is already finished
  if (finishedModules.any((ref) => ref.path == moduleRef.path)) {
    return true;
  }

  /// If this is the module of the next reading
  if (nextReadingPathModuleId != null &&
      nextReadingPathModuleId.path == moduleRef.path) {
    return true;
  }

  /// Otherwise, no access
  return false;
}

bool canAccessReading(
  DocumentReference readingRef,
  bool isVipUser,
  List<DocumentReference> finishedReadings,
  DocumentReference nextReadingPath,
  bool isReadingPremium,
) {
  // 1. Already finished
  if (finishedReadings.any((ref) => ref.path == readingRef.path)) {
    return true;
  }

  // 2. Is the next reading in sequence
  if (nextReadingPath != null && nextReadingPath.path == readingRef.path) {
    if (!isReadingPremium) {
      return true;
    } else {
      return isVipUser;
    }
  }

  // 3. All other cases are blocked
  return false;
}

List<DocumentReference> getAllModuleRefs() {
  final List<DocumentReference> allModuleRefs = [
    FirebaseFirestore.instance.doc('/modules/module-1'),
    FirebaseFirestore.instance.doc('/modules/module-2'),
    FirebaseFirestore.instance.doc('/modules/module-3'),
    FirebaseFirestore.instance.doc('/modules/module-4'),
    FirebaseFirestore.instance.doc('/modules/module-5'),
    FirebaseFirestore.instance.doc('/modules/module-6'),
    FirebaseFirestore.instance.doc('/modules/module-7'),
  ];
  return allModuleRefs;
}

String getCurrentLesson(String? lessonDocumentID) {
  if (lessonDocumentID == null) return "";
  if (lessonDocumentID.isEmpty) return "";

  // Extract digits from the string
  final digits = lessonDocumentID.replaceAll(RegExp(r'[^0-9]'), "");

  if (digits.isEmpty) return "";

  // Return the last digit
  return digits.substring(digits.length - 1);
}

bool isAudioRefNull(dynamic audioRef) {
  return audioRef == null;
}
