// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class AppLocalizations {
  AppLocalizations();

  static AppLocalizations? _current;

  static AppLocalizations get current {
    assert(
      _current != null,
      'No instance of AppLocalizations was loaded. Try to initialize the AppLocalizations delegate before accessing AppLocalizations.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<AppLocalizations> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = AppLocalizations();
      AppLocalizations._current = instance;

      return instance;
    });
  }

  static AppLocalizations of(BuildContext context) {
    final instance = AppLocalizations.maybeOf(context);
    assert(
      instance != null,
      'No instance of AppLocalizations present in the widget tree. Did you add AppLocalizations.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static AppLocalizations? maybeOf(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  /// `Dynamic Agenda`
  String get appTitle {
    return Intl.message('Dynamic Agenda', name: 'appTitle', desc: '', args: []);
  }

  /// `Verifying session...`
  String get verifyingSession {
    return Intl.message(
      'Verifying session...',
      name: 'verifyingSession',
      desc: '',
      args: [],
    );
  }

  /// `Connected successfully`
  String get connectedSuccessfully {
    return Intl.message(
      'Connected successfully',
      name: 'connectedSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Firebase initialization error`
  String get firebaseInitError {
    return Intl.message(
      'Firebase initialization error',
      name: 'firebaseInitError',
      desc: '',
      args: [],
    );
  }

  /// `Calendar`
  String get calendar {
    return Intl.message('Calendar', name: 'calendar', desc: '', args: []);
  }

  /// `{count} event(s) scheduled`
  String todayEventsCount(Object count) {
    return Intl.message(
      '$count event(s) scheduled',
      name: 'todayEventsCount',
      desc: '',
      args: [count],
    );
  }

  /// `No events`
  String get noEvents {
    return Intl.message('No events', name: 'noEvents', desc: '', args: []);
  }

  /// `on this date`
  String get noEventsSubtitle {
    return Intl.message(
      'on this date',
      name: 'noEventsSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Create new event`
  String get createEvent {
    return Intl.message(
      'Create new event',
      name: 'createEvent',
      desc: '',
      args: [],
    );
  }

  /// `Edit`
  String get edit {
    return Intl.message('Edit', name: 'edit', desc: '', args: []);
  }

  /// `Delete`
  String get delete {
    return Intl.message('Delete', name: 'delete', desc: '', args: []);
  }

  /// `Share schedule`
  String get shareSchedule {
    return Intl.message(
      'Share schedule',
      name: 'shareSchedule',
      desc: '',
      args: [],
    );
  }

  /// `Scan QR`
  String get scanQr {
    return Intl.message('Scan QR', name: 'scanQr', desc: '', args: []);
  }

  /// `Change schedule`
  String get changeSchedule {
    return Intl.message(
      'Change schedule',
      name: 'changeSchedule',
      desc: '',
      args: [],
    );
  }

  /// `Clear schedule`
  String get clearSchedule {
    return Intl.message(
      'Clear schedule',
      name: 'clearSchedule',
      desc: '',
      args: [],
    );
  }

  /// `New schedule`
  String get newSchedule {
    return Intl.message(
      'New schedule',
      name: 'newSchedule',
      desc: '',
      args: [],
    );
  }

  /// `Retry`
  String get retry {
    return Intl.message('Retry', name: 'retry', desc: '', args: []);
  }

  /// `OK`
  String get ok {
    return Intl.message('OK', name: 'ok', desc: '', args: []);
  }

  /// `Cancel`
  String get cancel {
    return Intl.message('Cancel', name: 'cancel', desc: '', args: []);
  }

  /// `Login`
  String get login {
    return Intl.message('Login', name: 'login', desc: '', args: []);
  }

  /// `Register`
  String get register {
    return Intl.message('Register', name: 'register', desc: '', args: []);
  }

  /// `Logout`
  String get logout {
    return Intl.message('Logout', name: 'logout', desc: '', args: []);
  }

  /// `Created successfully`
  String get createdSuccessfully {
    return Intl.message(
      'Created successfully',
      name: 'createdSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Deleted successfully`
  String get deletedSuccessfully {
    return Intl.message(
      'Deleted successfully',
      name: 'deletedSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Error`
  String get error {
    return Intl.message('Error', name: 'error', desc: '', args: []);
  }

  /// `Change schedule`
  String get menu_change_schedule {
    return Intl.message(
      'Change schedule',
      name: 'menu_change_schedule',
      desc: '',
      args: [],
    );
  }

  /// `Clear schedule`
  String get menu_clear_schedule {
    return Intl.message(
      'Clear schedule',
      name: 'menu_clear_schedule',
      desc: '',
      args: [],
    );
  }

  /// `New schedule`
  String get menu_new_schedule {
    return Intl.message(
      'New schedule',
      name: 'menu_new_schedule',
      desc: '',
      args: [],
    );
  }

  /// `Share schedule`
  String get menu_share_schedule {
    return Intl.message(
      'Share schedule',
      name: 'menu_share_schedule',
      desc: '',
      args: [],
    );
  }

  /// `Scan QR`
  String get menu_scan_qr {
    return Intl.message('Scan QR', name: 'menu_scan_qr', desc: '', args: []);
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'es'),
      Locale.fromSubtags(languageCode: 'fr'),
      Locale.fromSubtags(languageCode: 'pt'),
      Locale.fromSubtags(languageCode: 'ja'),
      Locale.fromSubtags(languageCode: 'de'),
      Locale.fromSubtags(languageCode: 'it'),
      Locale.fromSubtags(languageCode: 'nl'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<AppLocalizations> load(Locale locale) => AppLocalizations.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
