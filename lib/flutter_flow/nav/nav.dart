import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '/backend/backend.dart';

import '/auth/base_auth_user_provider.dart';

import '/backend/push_notifications/push_notifications_handler.dart'
    show PushNotificationsHandler;
import '/main.dart';
import '/flutter_flow/flutter_flow_util.dart';

import '/index.dart';

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  BaseAuthUser? initialUser;
  BaseAuthUser? user;
  bool showSplashImage = true;
  String? _redirectLocation;

  /// Determines whether the app will refresh and build again when a sign
  /// in or sign out happens. This is useful when the app is launched or
  /// on an unexpected logout. However, this must be turned off when we
  /// intend to sign in/out and then navigate or perform any actions after.
  /// Otherwise, this will trigger a refresh and interrupt the action(s).
  bool notifyOnAuthChange = true;

  bool get loading => user == null || showSplashImage;
  bool get loggedIn => user?.loggedIn ?? false;
  bool get initiallyLoggedIn => initialUser?.loggedIn ?? false;
  bool get shouldRedirect => loggedIn && _redirectLocation != null;

  String getRedirectLocation() => _redirectLocation!;
  bool hasRedirect() => _redirectLocation != null;
  void setRedirectLocationIfUnset(String loc) => _redirectLocation ??= loc;
  void clearRedirectLocation() => _redirectLocation = null;

  /// Mark as not needing to notify on a sign in / out when we intend
  /// to perform subsequent actions (such as navigation) afterwards.
  void updateNotifyOnAuthChange(bool notify) => notifyOnAuthChange = notify;

  void update(BaseAuthUser newUser) {
    final shouldUpdate =
        user?.uid == null || newUser.uid == null || user?.uid != newUser.uid;
    initialUser ??= newUser;
    user = newUser;
    // Refresh the app on auth change unless explicitly marked otherwise.
    // No need to update unless the user has changed.
    if (notifyOnAuthChange && shouldUpdate) {
      notifyListeners();
    }
    // Once again mark the notifier as needing to update on auth change
    // (in order to catch sign in / out events).
    updateNotifyOnAuthChange(true);
  }

  void stopShowingSplashImage() {
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(
      initialLocation: '/',
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      navigatorKey: appNavigatorKey,
      errorBuilder: (context, state) =>
          appStateNotifier.loggedIn ? NavBarPage() : LandingPageWidget(),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) =>
              appStateNotifier.loggedIn ? NavBarPage() : LandingPageWidget(),
        ),
        FFRoute(
          name: LandingPageWidget.routeName,
          path: LandingPageWidget.routePath,
          builder: (context, params) => LandingPageWidget(),
        ),
        FFRoute(
          name: SignUpWidget.routeName,
          path: SignUpWidget.routePath,
          builder: (context, params) => SignUpWidget(),
        ),
        FFRoute(
          name: AccCreatedSuccessfullyWidget.routeName,
          path: AccCreatedSuccessfullyWidget.routePath,
          builder: (context, params) => AccCreatedSuccessfullyWidget(),
        ),
        FFRoute(
          name: SignInWidget.routeName,
          path: SignInWidget.routePath,
          builder: (context, params) => SignInWidget(),
        ),
        FFRoute(
          name: OnboardingIntroWidget.routeName,
          path: OnboardingIntroWidget.routePath,
          builder: (context, params) => OnboardingIntroWidget(),
        ),
        FFRoute(
          name: OnboardingTransitionWidget.routeName,
          path: OnboardingTransitionWidget.routePath,
          builder: (context, params) => OnboardingTransitionWidget(),
        ),
        FFRoute(
          name: OnboardingSetIntentionWidget.routeName,
          path: OnboardingSetIntentionWidget.routePath,
          builder: (context, params) => OnboardingSetIntentionWidget(),
        ),
        FFRoute(
          name: OnboardingChooseUrExWidget.routeName,
          path: OnboardingChooseUrExWidget.routePath,
          builder: (context, params) => OnboardingChooseUrExWidget(),
        ),
        FFRoute(
          name: OnboardingExFilesFirebaseWidget.routeName,
          path: OnboardingExFilesFirebaseWidget.routePath,
          builder: (context, params) => OnboardingExFilesFirebaseWidget(),
        ),
        FFRoute(
          name: OnboardingChosenBossWidget.routeName,
          path: OnboardingChosenBossWidget.routePath,
          asyncParams: {
            'selectedBoss': getDoc(['bosses'], BossesRecord.fromSnapshot),
          },
          builder: (context, params) => OnboardingChosenBossWidget(
            selectedBoss: params.getParam(
              'selectedBoss',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: OnboardingBeforeQuestBeginWidget.routeName,
          path: OnboardingBeforeQuestBeginWidget.routePath,
          builder: (context, params) => OnboardingBeforeQuestBeginWidget(),
        ),
        FFRoute(
          name: OnboardingTransition2Widget.routeName,
          path: OnboardingTransition2Widget.routePath,
          builder: (context, params) => OnboardingTransition2Widget(),
        ),
        FFRoute(
          name: HomeScreenWidget.routeName,
          path: HomeScreenWidget.routePath,
          builder: (context, params) => params.isEmpty
              ? NavBarPage(initialPage: 'HomeScreen')
              : HomeScreenWidget(),
        ),
        FFRoute(
          name: JourneyScreenWidget.routeName,
          path: JourneyScreenWidget.routePath,
          builder: (context, params) => params.isEmpty
              ? NavBarPage(initialPage: 'JourneyScreen')
              : JourneyScreenWidget(),
        ),
        FFRoute(
          name: AccountScreenWidget.routeName,
          path: AccountScreenWidget.routePath,
          builder: (context, params) => params.isEmpty
              ? NavBarPage(initialPage: 'AccountScreen')
              : AccountScreenWidget(),
        ),
        FFRoute(
          name: ModuleHomeWidget.routeName,
          path: ModuleHomeWidget.routePath,
          asyncParams: {
            'selectedModule': getDoc(['modules'], ModulesRecord.fromSnapshot),
          },
          builder: (context, params) => ModuleHomeWidget(
            selectedModule: params.getParam(
              'selectedModule',
              ParamType.Document,
            ),
            tabIndex: params.getParam(
              'tabIndex',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: LessonHomeWidget.routeName,
          path: LessonHomeWidget.routePath,
          asyncParams: {
            'selectedLesson': getDoc(['lessons'], LessonsRecord.fromSnapshot),
          },
          builder: (context, params) => LessonHomeWidget(
            selectedLesson: params.getParam(
              'selectedLesson',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: ReadingHomeWidget.routeName,
          path: ReadingHomeWidget.routePath,
          asyncParams: {
            'selectedReading':
                getDoc(['readings'], ReadingsRecord.fromSnapshot),
          },
          builder: (context, params) => ReadingHomeWidget(
            selectedReading: params.getParam(
              'selectedReading',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: EditProfileWidget.routeName,
          path: EditProfileWidget.routePath,
          builder: (context, params) => EditProfileWidget(),
        ),
        FFRoute(
          name: SelectProfileImageWidget.routeName,
          path: SelectProfileImageWidget.routePath,
          asyncParams: {
            'currentUser': getDoc(['users'], UsersRecord.fromSnapshot),
          },
          builder: (context, params) => SelectProfileImageWidget(
            currentUser: params.getParam(
              'currentUser',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: RitualHomeWidget.routeName,
          path: RitualHomeWidget.routePath,
          asyncParams: {
            'selectedRitual': getDoc(['rituals'], RitualsRecord.fromSnapshot),
          },
          builder: (context, params) => RitualHomeWidget(
            selectedRitual: params.getParam(
              'selectedRitual',
              ParamType.Document,
            ),
          ),
        ),
        FFRoute(
          name: BadgeUnlockedWidget.routeName,
          path: BadgeUnlockedWidget.routePath,
          asyncParams: {
            'achievedBadge': getDoc(['badges'], BadgesRecord.fromSnapshot),
          },
          builder: (context, params) => BadgeUnlockedWidget(
            achievedBadge: params.getParam(
              'achievedBadge',
              ParamType.Document,
            ),
            isFinalBadge: params.getParam(
              'isFinalBadge',
              ParamType.bool,
            ),
          ),
        ),
        FFRoute(
          name: ChangePasswordWidget.routeName,
          path: ChangePasswordWidget.routePath,
          builder: (context, params) => ChangePasswordWidget(),
        ),
        FFRoute(
          name: PurchaseScreenWidget.routeName,
          path: PurchaseScreenWidget.routePath,
          builder: (context, params) => PurchaseScreenWidget(),
        ),
        FFRoute(
          name: SuccessfullyPurchasedWidget.routeName,
          path: SuccessfullyPurchasedWidget.routePath,
          builder: (context, params) => SuccessfullyPurchasedWidget(),
        ),
        FFRoute(
          name: NotificationScreenWidget.routeName,
          path: NotificationScreenWidget.routePath,
          builder: (context, params) => NotificationScreenWidget(),
        ),
        FFRoute(
          name: ExmonsterExplosionWidget.routeName,
          path: ExmonsterExplosionWidget.routePath,
          builder: (context, params) => ExmonsterExplosionWidget(),
        ),
        FFRoute(
          name: ExmonsterExplosion2Widget.routeName,
          path: ExmonsterExplosion2Widget.routePath,
          builder: (context, params) => ExmonsterExplosion2Widget(),
        ),
        FFRoute(
          name: FinalNoteWidget.routeName,
          path: FinalNoteWidget.routePath,
          builder: (context, params) => FinalNoteWidget(),
        ),
        FFRoute(
          name: ForgotPasswordWidget.routeName,
          path: ForgotPasswordWidget.routePath,
          builder: (context, params) => ForgotPasswordWidget(),
        ),
        FFRoute(
          name: ForgotPasswordEmailSentWidget.routeName,
          path: ForgotPasswordEmailSentWidget.routePath,
          builder: (context, params) => ForgotPasswordEmailSentWidget(),
        ),
        FFRoute(
          name: ExmonsterExplosion1Widget.routeName,
          path: ExmonsterExplosion1Widget.routePath,
          builder: (context, params) => ExmonsterExplosion1Widget(),
        ),
        FFRoute(
          name: OnboardingIntentionSettedWidget.routeName,
          path: OnboardingIntentionSettedWidget.routePath,
          builder: (context, params) => OnboardingIntentionSettedWidget(),
        ),
        FFRoute(
          name: EditProfileChangedUserNameWidget.routeName,
          path: EditProfileChangedUserNameWidget.routePath,
          builder: (context, params) => EditProfileChangedUserNameWidget(),
        ),
        FFRoute(
          name: WidgetTestPageWidget.routeName,
          path: WidgetTestPageWidget.routePath,
          builder: (context, params) => WidgetTestPageWidget(),
        )
      ].map((r) => r.toRoute(appStateNotifier)).toList(),
      observers: [routeObserver],
    );

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void goNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : goNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void pushNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : pushNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void safePop() {
    // If there is only one route on the stack, navigate to the initial
    // page instead of popping.
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

extension GoRouterExtensions on GoRouter {
  AppStateNotifier get appState => AppStateNotifier.instance;
  void prepareAuthEvent([bool ignoreRedirect = false]) =>
      appState.hasRedirect() && !ignoreRedirect
          ? null
          : appState.updateNotifyOnAuthChange(false);
  bool shouldRedirect(bool ignoreRedirect) =>
      !ignoreRedirect && appState.hasRedirect();
  void clearRedirectLocation() => appState.clearRedirectLocation();
  void setRedirectLocationIfUnset(String location) =>
      appState.updateNotifyOnAuthChange(false);
}

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(uri.queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo => extraMap.containsKey(kTransitionInfoKey)
      ? extraMap[kTransitionInfoKey] as TransitionInfo
      : TransitionInfo.appDefault();
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.allParams.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, {
    bool isList = false,
    List<String>? collectionNamePath,
    StructBuilder<T>? structBuilder,
  }) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(
      param,
      type,
      isList,
      collectionNamePath: collectionNamePath,
      structBuilder: structBuilder,
    );
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.asyncParams = const {},
    this.routes = const [],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        redirect: (context, state) {
          if (appStateNotifier.shouldRedirect) {
            final redirectLocation = appStateNotifier.getRedirectLocation();
            appStateNotifier.clearRedirectLocation();
            return redirectLocation;
          }

          if (requireAuth && !appStateNotifier.loggedIn) {
            appStateNotifier.setRedirectLocationIfUnset(state.uri.toString());
            return '/landingPage';
          }
          return null;
        },
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = appStateNotifier.loading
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
              : PushNotificationsHandler(child: page);

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    child: child,
                  ).buildTransitions(
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ),
                )
              : MaterialPage(key: state.pageKey, child: child);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => TransitionInfo(hasTransition: false);
}

class RootPageContext {
  const RootPageContext(this.isRootPage, [this.errorRoute]);
  final bool isRootPage;
  final String? errorRoute;

  static bool isInactiveRootPage(BuildContext context) {
    final rootPageContext = context.read<RootPageContext?>();
    final isRootPage = rootPageContext?.isRootPage ?? false;
    final location = GoRouterState.of(context).uri.toString();
    return isRootPage &&
        location != '/' &&
        location != rootPageContext?.errorRoute;
  }

  static Widget wrap(Widget child, {String? errorRoute}) => Provider.value(
        value: RootPageContext(true, errorRoute),
        child: child,
      );
}

extension GoRouterLocationExtension on GoRouter {
  String getCurrentLocation() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}
