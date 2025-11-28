import 'dart:async';

import 'serialization_util.dart';
import '/backend/backend.dart';
import '../../flutter_flow/flutter_flow_util.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';


final _handledMessageIds = <String?>{};

class PushNotificationsHandler extends StatefulWidget {
  const PushNotificationsHandler({Key? key, required this.child})
      : super(key: key);

  final Widget child;

  @override
  _PushNotificationsHandlerState createState() =>
      _PushNotificationsHandlerState();
}

class _PushNotificationsHandlerState extends State<PushNotificationsHandler> {
  bool _loading = false;

  Future handleOpenedPushNotification() async {
    if (isWeb) {
      return;
    }

    final notification = await FirebaseMessaging.instance.getInitialMessage();
    if (notification != null) {
      await _handlePushNotification(notification);
    }
    FirebaseMessaging.onMessageOpenedApp.listen(_handlePushNotification);
  }

  Future _handlePushNotification(RemoteMessage message) async {
    if (_handledMessageIds.contains(message.messageId)) {
      return;
    }
    _handledMessageIds.add(message.messageId);

    safeSetState(() => _loading = true);
    try {
      final initialPageName = message.data['initialPageName'] as String;
      final initialParameterData = getInitialParameterData(message.data);
      final parametersBuilder = parametersBuilderMap[initialPageName];
      if (parametersBuilder != null) {
        final parameterData = await parametersBuilder(initialParameterData);
        if (mounted) {
          context.pushNamed(
            initialPageName,
            pathParameters: parameterData.pathParameters,
            extra: parameterData.extra,
          );
        } else {
          appNavigatorKey.currentContext?.pushNamed(
            initialPageName,
            pathParameters: parameterData.pathParameters,
            extra: parameterData.extra,
          );
        }
      }
    } catch (e) {
      print('Error: $e');
    } finally {
      safeSetState(() => _loading = false);
    }
  }

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      handleOpenedPushNotification();
    });
  }

  @override
  Widget build(BuildContext context) => _loading
      ? Container(
          color: Color(0xFF0C042E),
          child: Center(
            child: Image.asset(
              'assets/images/Animation_64_x_64.gif',
              width: MediaQuery.sizeOf(context).width * 0.5,
              fit: BoxFit.fill,
            ),
          ),
        )
      : widget.child;
}

class ParameterData {
  const ParameterData(
      {this.requiredParams = const {}, this.allParams = const {}});
  final Map<String, String?> requiredParams;
  final Map<String, dynamic> allParams;

  Map<String, String> get pathParameters => Map.fromEntries(
        requiredParams.entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
  Map<String, dynamic> get extra => Map.fromEntries(
        allParams.entries.where((e) => e.value != null),
      );

  static Future<ParameterData> Function(Map<String, dynamic>) none() =>
      (data) async => ParameterData();
}

final parametersBuilderMap =
    <String, Future<ParameterData> Function(Map<String, dynamic>)>{
  'LandingPage': ParameterData.none(),
  'SignUp': ParameterData.none(),
  'Acc_Created_successfully': ParameterData.none(),
  'SignIn': ParameterData.none(),
  'Onboarding_Intro': ParameterData.none(),
  'Onboarding_Transition': ParameterData.none(),
  'Onboarding_set_Intention': ParameterData.none(),
  'Onboarding_choose_ur_ex': ParameterData.none(),
  'Onboarding_ex_files_firebase': ParameterData.none(),
  'Onboarding_chosen_boss': (data) async => ParameterData(
        allParams: {
          'selectedBoss': await getDocumentParameter<BossesRecord>(
              data, 'selectedBoss', BossesRecord.fromSnapshot),
        },
      ),
  'Onboarding_before_quest_begin': ParameterData.none(),
  'Onboarding_Transition_2': ParameterData.none(),
  'HomeScreen': ParameterData.none(),
  'JourneyScreen': ParameterData.none(),
  'AccountScreen': ParameterData.none(),
  'ModuleHome': (data) async => ParameterData(
        allParams: {
          'selectedModule': await getDocumentParameter<ModulesRecord>(
              data, 'selectedModule', ModulesRecord.fromSnapshot),
          'tabIndex': getParameter<int>(data, 'tabIndex'),
        },
      ),
  'LessonHome': (data) async => ParameterData(
        allParams: {
          'selectedLesson': await getDocumentParameter<LessonsRecord>(
              data, 'selectedLesson', LessonsRecord.fromSnapshot),
        },
      ),
  'ReadingHome': (data) async => ParameterData(
        allParams: {
          'selectedReading': await getDocumentParameter<ReadingsRecord>(
              data, 'selectedReading', ReadingsRecord.fromSnapshot),
        },
      ),
  'EditProfile': ParameterData.none(),
  'selectProfileImage': (data) async => ParameterData(
        allParams: {
          'currentUser': await getDocumentParameter<UsersRecord>(
              data, 'currentUser', UsersRecord.fromSnapshot),
        },
      ),
  'RitualHome': (data) async => ParameterData(
        allParams: {
          'selectedRitual': await getDocumentParameter<RitualsRecord>(
              data, 'selectedRitual', RitualsRecord.fromSnapshot),
        },
      ),
  'BadgeUnlocked': (data) async => ParameterData(
        allParams: {
          'achievedBadge': await getDocumentParameter<BadgesRecord>(
              data, 'achievedBadge', BadgesRecord.fromSnapshot),
          'isFinalBadge': getParameter<bool>(data, 'isFinalBadge'),
        },
      ),
  'ChangePassword': ParameterData.none(),
  'PurchaseScreen': ParameterData.none(),
  'SuccessfullyPurchased': ParameterData.none(),
  'NotificationScreen': ParameterData.none(),
  'ExmonsterExplosion': ParameterData.none(),
  'ExmonsterExplosion2': ParameterData.none(),
  'FinalNote': ParameterData.none(),
  'ForgotPassword': ParameterData.none(),
  'ForgotPasswordEmailSent': ParameterData.none(),
  'ExmonsterExplosion1': ParameterData.none(),
  'onboarding_intention_setted': ParameterData.none(),
  'EditProfile_changedUserName': ParameterData.none(),
  'widgetTestPage': ParameterData.none(),
};

Map<String, dynamic> getInitialParameterData(Map<String, dynamic> data) {
  try {
    final parameterDataStr = data['parameterData'];
    if (parameterDataStr == null ||
        parameterDataStr is! String ||
        parameterDataStr.isEmpty) {
      return {};
    }
    return jsonDecode(parameterDataStr) as Map<String, dynamic>;
  } catch (e) {
    print('Error parsing parameter data: $e');
    return {};
  }
}
