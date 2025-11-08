// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Dynamische Agenda';

  @override
  String get verifyingSession => 'Sitzung wird überprüft...';

  @override
  String get connectedSuccessfully => 'Erfolgreich verbunden';

  @override
  String get firebaseInitError => 'Fehler bei der Firebase-Initialisierung';

  @override
  String get calendar => 'Kalender';

  @override
  String get selectLanguage => 'Sprache auswählen';

  @override
  String todayEventsCount(Object count) {
    return '$count Ereignis(se) geplant';
  }

  @override
  String get noEvents => 'Keine Ereignisse';

  @override
  String get noEventsSubtitle => 'an diesem Datum';

  @override
  String get createEvent => 'Neues Ereignis erstellen';

  @override
  String get edit => 'Bearbeiten';

  @override
  String get delete => 'Löschen';

  @override
  String get shareSchedule => 'Stundenplan teilen';

  @override
  String get scanQr => 'QR scannen';

  @override
  String get changeSchedule => 'Stundenplan ändern';

  @override
  String get clearSchedule => 'Stundenplan löschen';

  @override
  String get newSchedule => 'Neuer Stundenplan';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get login => 'Anmelden';

  @override
  String get google_login => 'Sign in with Google';

  @override
  String get register => 'Registrieren';

  @override
  String get logout => 'Abmelden';

  @override
  String get createdSuccessfully => 'Erfolgreich erstellt';

  @override
  String get deletedSuccessfully => 'Erfolgreich gelöscht';

  @override
  String get error => 'Fehler';

  @override
  String get menu_change_schedule => 'Stundenplan ändern';

  @override
  String get menu_clear_schedule => 'Stundenplan löschen';

  @override
  String get menu_new_schedule => 'Neuer Stundenplan';

  @override
  String get menu_share_schedule => 'Stundenplan teilen';

  @override
  String get menu_scan_qr => 'QR scannen';

  @override
  String get share_schedule_title => 'Stundenplan teilen';

  @override
  String get share_by_link => 'Per Link teilen';

  @override
  String get share_by_link_subtitle => 'Sende einen Link über Apps';

  @override
  String get generate_qr => 'QR-Code generieren';

  @override
  String get generate_qr_subtitle => 'Zeigt einen QR zum Scannen';

  @override
  String get sharing_schedule => 'Stundenplan wird geteilt...';

  @override
  String get schedule_shared_success => 'Stundenplan erfolgreich geteilt';

  @override
  String get generating_qr => 'QR-Code wird generiert...';

  @override
  String get qr_generation_error => 'Fehler beim Erstellen des QR-Codes';

  @override
  String get scan_this_qr_subtitle =>
      'Scanne diesen Code, um den Stundenplan zu importieren';

  @override
  String get see_all_events => 'Alle Ereignisse anzeigen';

  @override
  String get today_label => 'Heute:';

  @override
  String get description => 'Beschreibung';

  @override
  String get no_description => 'Keine Beschreibung';

  @override
  String get error_showing_event_details =>
      'Fehler beim Anzeigen der Ereignisdetails';

  @override
  String get cannot_navigate_to_events =>
      'Kann nicht zu Ereignissen navigieren';

  @override
  String get navigation_error => 'Navigationsfehler';

  @override
  String get delete_event_title => 'Ereignis löschen';

  @override
  String delete_event_confirmation(Object title) {
    return 'Möchten Sie \"$title\" wirklich löschen?';
  }

  @override
  String get event_deleted_success => 'Ereignis erfolgreich gelöscht';

  @override
  String get error_deleting_event => 'Fehler beim Löschen des Ereignisses';

  @override
  String get new_event => 'Neues Ereignis';

  @override
  String get edit_event => 'Ereignis bearbeiten';

  @override
  String get title_label => 'Titel';

  @override
  String get date_label => 'Datum';

  @override
  String get save => 'Speichern';

  @override
  String get title_required => 'Titel ist erforderlich';

  @override
  String get search_hint => 'Titel, Beschreibung oder Datum suchen';

  @override
  String get past_label => 'Vergangen';

  @override
  String get upcoming_label => 'Bevorstehend';

  @override
  String get attention_title => 'Achtung!';

  @override
  String get delete_all_events_warning =>
      'Diese Aktion löscht dauerhaft alle Ihre Ereignisse. Sind Sie sicher?';

  @override
  String get delete_all_events_deleted => 'Alle Ereignisse wurden gelöscht';

  @override
  String get notifications => 'Benachrichtigungen';

  @override
  String get notifications_enabled => 'Erinnerungen aktiviert';

  @override
  String get notifications_disabled => 'Erinnerungen deaktiviert';

  @override
  String get language => 'Sprache';

  @override
  String get delete_all_events_title => 'Alle Ereignisse löschen';

  @override
  String get settings_title => 'Einstellungen';

  @override
  String get theme => 'Thema';

  @override
  String get dark_mode => 'Dunkler Modus';

  @override
  String get light_mode => 'Heller Modus';

  @override
  String theme_changed(Object mode) {
    return 'Thema geändert zu $mode';
  }

  @override
  String get about => 'Über';

  @override
  String version_label(Object version) {
    return 'Version $version';
  }

  @override
  String get irreversible_action =>
      'Diese Aktion kann nicht rückgängig gemacht werden';

  @override
  String get made_with_love => 'Mit ❤️ gemacht, um dein Leben zu organisieren';

  @override
  String get nav_home => 'Start';

  @override
  String get nav_calendar => 'Kalender';

  @override
  String get nav_events => 'Ereignisse';

  @override
  String get nav_settings => 'Einstellungen';

  @override
  String get nav_world => 'Welt';

  @override
  String get events_menu => 'Ereignisse';

  @override
  String get calendar_menu => 'Kalender';

  @override
  String get loading_events => 'Lade Ereignisse...';

  @override
  String get months_january => 'Januar';

  @override
  String get months_february => 'Februar';

  @override
  String get months_march => 'März';

  @override
  String get months_april => 'April';

  @override
  String get months_may => 'Mai';

  @override
  String get months_june => 'Juni';

  @override
  String get months_july => 'Juli';

  @override
  String get months_august => 'August';

  @override
  String get months_september => 'September';

  @override
  String get months_october => 'Oktober';

  @override
  String get months_november => 'November';

  @override
  String get months_december => 'Dezember';

  @override
  String get create_first_event =>
      'Erstelle dein erstes Ereignis mit dem Button';

  @override
  String get notificationSettingsTitle => 'Benachrichtigungseinstellungen';

  @override
  String get generalNotifications => 'Allgemeine Benachrichtigungen';

  @override
  String get enableAllNotificationsSubtitle =>
      'Alle Benachrichtigungen aktivieren';

  @override
  String get hour => 'Stunde';

  @override
  String get remindEvent => 'Erinnere an Ereignis:';

  @override
  String minutesBefore(Object minutes) {
    return '$minutes Min. vorher';
  }

  @override
  String hoursBefore(Object hours) {
    return '${hours}h vorher';
  }

  @override
  String get all => 'Alle';

  @override
  String get newEvent => 'Neu';

  @override
  String get confirmDeleteEventBody =>
      'Sind Sie sicher, dass Sie dieses Ereignis löschen möchten?';

  @override
  String get confirmDeleteEventBody2 => 'Möchten Sie dieses Ereignis löschen?';

  @override
  String get no => 'Nein';

  @override
  String get yes => 'Ja';

  @override
  String get monday => 'Montag';

  @override
  String get tuesday => 'Dienstag';

  @override
  String get wednesday => 'Mittwoch';

  @override
  String get thursday => 'Donnerstag';

  @override
  String get friday => 'Freitag';

  @override
  String get schedule => 'STUNDENPLAN';

  @override
  String get completed => 'abgeschlossen';

  @override
  String get classes => 'Kurse';

  @override
  String get addSubject => 'Fach hinzufügen';

  @override
  String get tapEmptyCellToAdd =>
      'Tippe eine leere Zelle an, um ein Fach hinzuzufügen';

  @override
  String get cleanScheduleConfirmation => 'Stundenplan löschen?';

  @override
  String get cleanScheduleBody =>
      'Dies löscht alle Fächer aus dem aktuellen Stundenplan.';

  @override
  String get clean => 'Löschen';

  @override
  String get mySchedules => 'Meine Stundenpläne';

  @override
  String get createNewSchedule => 'Neuen Stundenplan erstellen';

  @override
  String get noSchedulesCreated => 'Sie haben keine Stundenpläne erstellt';

  @override
  String get tapPlusToCreate => 'Tippe auf +, um einen zu erstellen';

  @override
  String changingTo(Object scheduleName) {
    return 'Wechsle zu\n$scheduleName...';
  }

  @override
  String scheduleActivated(Object scheduleName) {
    return 'Stundenplan \"$scheduleName\" aktiviert';
  }

  @override
  String errorChangingSchedule(Object error) {
    return 'Fehler beim Wechseln des Stundenplans: $error';
  }

  @override
  String get active => 'AKTIV';

  @override
  String get noActiveSchedule => 'Sie haben keinen aktiven Stundenplan';

  @override
  String get createFirstSchedule =>
      'Erstelle deinen ersten Stundenplan, um zu beginnen';

  @override
  String get createSchedule => 'Stundenplan erstellen';

  @override
  String get deleteSubject => 'Fach löschen';

  @override
  String deleteSubjectConfirmation(Object subjectName) {
    return '$subjectName löschen?';
  }

  @override
  String get recess => 'PAUSE';

  @override
  String get world_news => 'Weltnachrichten';

  @override
  String get error_loading_news => 'Fehler beim Laden der Nachrichten';

  @override
  String get removed_from_favorites => 'Von Favoriten entfernt';

  @override
  String get added_to_favorites => 'Zu Favoriten hinzugefügt';

  @override
  String get no_news_available => 'Keine Nachrichten verfügbar';

  @override
  String get favorites_title => 'Favoriten';

  @override
  String get no_favorites => 'Du hast noch keine Favoriten';

  @override
  String get favorites_instructions =>
      'Füge Nachrichten von der Hauptseite zu Favoriten hinzu';

  @override
  String get no_title => 'Kein Titel';

  @override
  String by_author(Object author) {
    return 'Von: $author';
  }

  @override
  String get user_not_found => 'Benutzer nicht gefunden';

  @override
  String get wrong_password => 'Falsches Passwort';

  @override
  String get email_label => 'E-Mail';

  @override
  String get ingresa_tu_correo => 'Geben Sie Ihre E-Mail ein';

  @override
  String get ingresa_un_correo_valido => 'Geben Sie eine gültige E-Mail ein';

  @override
  String get password_label => 'Passwort';

  @override
  String get ingresa_tu_contrasena => 'Geben Sie Ihr Passwort ein';

  @override
  String get minimo_6_caracteres => 'Mindestens 6 Zeichen';

  @override
  String get invalid_email => 'Ungültige E-Mail';

  @override
  String get login_success => 'Anmeldung erfolgreich ✅';

  @override
  String get register_success => 'Benutzer erfolgreich registriert ✅';

  @override
  String get forgot_password => 'Passwort vergessen?';

  @override
  String get no_account_register => 'Noch kein Konto? Registrieren';

  @override
  String get no_account => 'Noch kein Konto?';

  @override
  String get register_now => 'Registrieren';

  @override
  String get email_already_in_use => 'E-Mail bereits vergeben';

  @override
  String get weak_password => 'Schwaches Passwort';

  @override
  String get already_have_account => 'Bereits ein Konto? Anmelden';

  @override
  String get forgot_password_message =>
      'Geben Sie Ihre E-Mail ein und wir senden Ihnen einen Link zum Zurücksetzen Ihres Passworts.';

  @override
  String get send_recovery_email => 'Wiederherstellungs-E-Mail senden';

  @override
  String get email_sent_title => 'E-Mail gesendet!';

  @override
  String get email_sent_subtitle =>
      'Überprüfen Sie Ihren Posteingang und befolgen Sie die Anweisungen.';

  @override
  String get welcome_back => 'Willkommen zurück!';

  @override
  String get welcome_title => 'Willkommen bei Agenda AI';

  @override
  String get welcome_subtitle =>
      'Organisieren Sie Ihre Aufgaben, Prüfungen und Ihren Kalender intelligent.';

  @override
  String get start_session => 'Sitzung starten';

  @override
  String get guest_entry => 'Als Gast einloggen';

  @override
  String get event_created => '✅ Ereignis erstellt';

  @override
  String event_created_body(Object title) {
    return 'Erinnerung für \"$title\" geplant';
  }

  @override
  String get event_created_success => 'Ereignis erfolgreich erstellt';

  @override
  String get date_not_available => 'Datum nicht verfügbar';

  @override
  String get content_unavailable =>
      'Vollständiger Inhalt nicht verfügbar. Besuchen Sie den Original-Link, um mehr zu lesen.';

  @override
  String get url_not_available_for_share => 'URL nicht verfügbar zum Teilen';

  @override
  String get share_label => 'Teilen';

  @override
  String get remove_label => 'Entfernen';

  @override
  String get comments_coming_soon => 'Kommentar-Funktion kommt bald';

  @override
  String get comment_label => 'Kommentar';
}
