import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ja.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('ja')];

  /// アプリケーション名
  ///
  /// In ja, this message translates to:
  /// **'FieldNote'**
  String get appTitle;

  /// アプリケーションのサブタイトル
  ///
  /// In ja, this message translates to:
  /// **'思考せずに計画する生産性アシスタント'**
  String get appSubtitle;

  /// No description provided for @dashboard.
  ///
  /// In ja, this message translates to:
  /// **'ダッシュボード'**
  String get dashboard;

  /// No description provided for @tasks.
  ///
  /// In ja, this message translates to:
  /// **'タスク'**
  String get tasks;

  /// No description provided for @schedule.
  ///
  /// In ja, this message translates to:
  /// **'スケジュール'**
  String get schedule;

  /// No description provided for @insights.
  ///
  /// In ja, this message translates to:
  /// **'インサイト'**
  String get insights;

  /// No description provided for @aiAssistant.
  ///
  /// In ja, this message translates to:
  /// **'AIアシスタント'**
  String get aiAssistant;

  /// No description provided for @focusMode.
  ///
  /// In ja, this message translates to:
  /// **'集中モード'**
  String get focusMode;

  /// No description provided for @completedToday.
  ///
  /// In ja, this message translates to:
  /// **'今日完了'**
  String get completedToday;

  /// No description provided for @planned.
  ///
  /// In ja, this message translates to:
  /// **'計画済み'**
  String get planned;

  /// No description provided for @focusScore.
  ///
  /// In ja, this message translates to:
  /// **'集中スコア'**
  String get focusScore;

  /// No description provided for @focusDuration.
  ///
  /// In ja, this message translates to:
  /// **'集中時間'**
  String get focusDuration;

  /// No description provided for @focusSessions.
  ///
  /// In ja, this message translates to:
  /// **'集中セッション'**
  String get focusSessions;

  /// No description provided for @addTask.
  ///
  /// In ja, this message translates to:
  /// **'タスクを追加'**
  String get addTask;

  /// No description provided for @quickAdd.
  ///
  /// In ja, this message translates to:
  /// **'クイック追加'**
  String get quickAdd;

  /// No description provided for @quickAddHint.
  ///
  /// In ja, this message translates to:
  /// **'例：明日10:00 顧客デモ 60分 #営業'**
  String get quickAddHint;

  /// No description provided for @dailyInsights.
  ///
  /// In ja, this message translates to:
  /// **'今日のインサイト'**
  String get dailyInsights;

  /// No description provided for @weeklyTrend.
  ///
  /// In ja, this message translates to:
  /// **'週間トレンド'**
  String get weeklyTrend;

  /// No description provided for @todayPerformance.
  ///
  /// In ja, this message translates to:
  /// **'今日のパフォーマンス'**
  String get todayPerformance;

  /// No description provided for @productiveTimeWindows.
  ///
  /// In ja, this message translates to:
  /// **'生産的な時間帯'**
  String get productiveTimeWindows;

  /// No description provided for @duration.
  ///
  /// In ja, this message translates to:
  /// **'期間'**
  String get duration;

  /// No description provided for @deadline.
  ///
  /// In ja, this message translates to:
  /// **'締切'**
  String get deadline;

  /// No description provided for @tags.
  ///
  /// In ja, this message translates to:
  /// **'タグ'**
  String get tags;

  /// No description provided for @priority.
  ///
  /// In ja, this message translates to:
  /// **'優先度'**
  String get priority;

  /// No description provided for @project.
  ///
  /// In ja, this message translates to:
  /// **'プロジェクト'**
  String get project;

  /// No description provided for @high.
  ///
  /// In ja, this message translates to:
  /// **'高'**
  String get high;

  /// No description provided for @medium.
  ///
  /// In ja, this message translates to:
  /// **'中'**
  String get medium;

  /// No description provided for @low.
  ///
  /// In ja, this message translates to:
  /// **'低'**
  String get low;

  /// No description provided for @inbox.
  ///
  /// In ja, this message translates to:
  /// **'受信箱'**
  String get inbox;

  /// No description provided for @scheduled.
  ///
  /// In ja, this message translates to:
  /// **'スケジュール済み'**
  String get scheduled;

  /// No description provided for @completed.
  ///
  /// In ja, this message translates to:
  /// **'完了'**
  String get completed;

  /// No description provided for @archived.
  ///
  /// In ja, this message translates to:
  /// **'アーカイブ'**
  String get archived;

  /// No description provided for @unscheduledTasks.
  ///
  /// In ja, this message translates to:
  /// **'未スケジュールのタスク'**
  String get unscheduledTasks;

  /// No description provided for @planWeek.
  ///
  /// In ja, this message translates to:
  /// **'週を計画'**
  String get planWeek;

  /// No description provided for @weeklyCalendar.
  ///
  /// In ja, this message translates to:
  /// **'週間カレンダー'**
  String get weeklyCalendar;

  /// No description provided for @startFocus.
  ///
  /// In ja, this message translates to:
  /// **'開始'**
  String get startFocus;

  /// No description provided for @pauseFocus.
  ///
  /// In ja, this message translates to:
  /// **'一時停止'**
  String get pauseFocus;

  /// No description provided for @stopFocus.
  ///
  /// In ja, this message translates to:
  /// **'停止'**
  String get stopFocus;

  /// No description provided for @focusNotification.
  ///
  /// In ja, this message translates to:
  /// **'通知は消音され、深い作業のためにタイマーが開始されます'**
  String get focusNotification;

  /// No description provided for @chatPlaceholder.
  ///
  /// In ja, this message translates to:
  /// **'質問またはヘルプを求める...'**
  String get chatPlaceholder;

  /// No description provided for @chatWelcome.
  ///
  /// In ja, this message translates to:
  /// **'こんにちは！生産性アシスタントです。タスクの計画、習慣の分析、より生産的な作業をお手伝いします。何をしたいですか？'**
  String get chatWelcome;

  /// No description provided for @login.
  ///
  /// In ja, this message translates to:
  /// **'ログイン'**
  String get login;

  /// No description provided for @register.
  ///
  /// In ja, this message translates to:
  /// **'登録'**
  String get register;

  /// No description provided for @email.
  ///
  /// In ja, this message translates to:
  /// **'メールアドレス'**
  String get email;

  /// No description provided for @password.
  ///
  /// In ja, this message translates to:
  /// **'パスワード'**
  String get password;

  /// No description provided for @forgotPassword.
  ///
  /// In ja, this message translates to:
  /// **'パスワードをお忘れですか？'**
  String get forgotPassword;

  /// No description provided for @save.
  ///
  /// In ja, this message translates to:
  /// **'保存'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In ja, this message translates to:
  /// **'キャンセル'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In ja, this message translates to:
  /// **'削除'**
  String get delete;

  /// No description provided for @edit.
  ///
  /// In ja, this message translates to:
  /// **'編集'**
  String get edit;

  /// No description provided for @close.
  ///
  /// In ja, this message translates to:
  /// **'閉じる'**
  String get close;

  /// No description provided for @errorGeneric.
  ///
  /// In ja, this message translates to:
  /// **'エラーが発生しました'**
  String get errorGeneric;

  /// No description provided for @errorNetwork.
  ///
  /// In ja, this message translates to:
  /// **'ネットワークエラー'**
  String get errorNetwork;

  /// No description provided for @errorAuth.
  ///
  /// In ja, this message translates to:
  /// **'認証エラー'**
  String get errorAuth;

  /// No description provided for @monday.
  ///
  /// In ja, this message translates to:
  /// **'月'**
  String get monday;

  /// No description provided for @tuesday.
  ///
  /// In ja, this message translates to:
  /// **'火'**
  String get tuesday;

  /// No description provided for @wednesday.
  ///
  /// In ja, this message translates to:
  /// **'水'**
  String get wednesday;

  /// No description provided for @thursday.
  ///
  /// In ja, this message translates to:
  /// **'木'**
  String get thursday;

  /// No description provided for @friday.
  ///
  /// In ja, this message translates to:
  /// **'金'**
  String get friday;

  /// No description provided for @saturday.
  ///
  /// In ja, this message translates to:
  /// **'土'**
  String get saturday;

  /// No description provided for @sunday.
  ///
  /// In ja, this message translates to:
  /// **'日'**
  String get sunday;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ja'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ja':
      return AppLocalizationsJa();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
