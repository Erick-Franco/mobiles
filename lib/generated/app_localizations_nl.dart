// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appTitle => 'Dynamische Agenda';

  @override
  String get verifyingSession => 'Sessie wordt geverifieerd...';

  @override
  String get connectedSuccessfully => 'Succesvol verbonden';

  @override
  String get firebaseInitError => 'Fout bij initialisatie van Firebase';

  @override
  String get calendar => 'Agenda';

  @override
  String get selectLanguage => 'Taal selecteren';

  @override
  String todayEventsCount(Object count) {
    return '$count evenement(en) gepland';
  }

  @override
  String get noEvents => 'Geen evenementen';

  @override
  String get noEventsSubtitle => 'op deze datum';

  @override
  String get createEvent => 'Nieuw evenement aanmaken';

  @override
  String get edit => 'Bewerken';

  @override
  String get delete => 'Verwijderen';

  @override
  String get shareSchedule => 'Rooster delen';

  @override
  String get scanQr => 'QR scannen';

  @override
  String get changeSchedule => 'Rooster wijzigen';

  @override
  String get clearSchedule => 'Rooster wissen';

  @override
  String get newSchedule => 'Nieuw rooster';

  @override
  String get retry => 'Opnieuw proberen';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Annuleren';

  @override
  String get login => 'Inloggen';

  @override
  String get google_login => 'Sign in with Google';

  @override
  String get register => 'Registreren';

  @override
  String get logout => 'Uitloggen';

  @override
  String get createdSuccessfully => 'Succesvol aangemaakt';

  @override
  String get deletedSuccessfully => 'Succesvol verwijderd';

  @override
  String get error => 'Fout';

  @override
  String get menu_change_schedule => 'Rooster wijzigen';

  @override
  String get menu_clear_schedule => 'Rooster wissen';

  @override
  String get menu_new_schedule => 'Nieuw rooster';

  @override
  String get menu_share_schedule => 'Rooster delen';

  @override
  String get menu_scan_qr => 'QR scannen';

  @override
  String get share_schedule_title => 'Rooster delen';

  @override
  String get share_by_link => 'Delen via link';

  @override
  String get share_by_link_subtitle => 'Stuur een link via apps';

  @override
  String get generate_qr => 'QR-code genereren';

  @override
  String get generate_qr_subtitle => 'Toont een QR om te scannen';

  @override
  String get sharing_schedule => 'Rooster wordt gedeeld...';

  @override
  String get schedule_shared_success => 'Rooster succesvol gedeeld';

  @override
  String get generating_qr => 'QR-code wordt gegenereerd...';

  @override
  String get qr_generation_error => 'Fout bij het genereren van QR';

  @override
  String get scan_this_qr_subtitle =>
      'Scan deze code om het rooster te importeren';

  @override
  String get see_all_events => 'Bekijk alle evenementen';

  @override
  String get today_label => 'Vandaag:';

  @override
  String get description => 'Beschrijving';

  @override
  String get no_description => 'Geen beschrijving';

  @override
  String get error_showing_event_details =>
      'Fout bij het weergeven van evenementdetails';

  @override
  String get cannot_navigate_to_events => 'Kan niet naar evenementen navigeren';

  @override
  String get navigation_error => 'Navigatiefout';

  @override
  String get delete_event_title => 'Evenement verwijderen';

  @override
  String delete_event_confirmation(Object title) {
    return 'Weet u zeker dat u \"$title\" wilt verwijderen?';
  }

  @override
  String get event_deleted_success => 'Evenement succesvol verwijderd';

  @override
  String get error_deleting_event =>
      'Fout bij het verwijderen van het evenement';

  @override
  String get new_event => 'Nieuw evenement';

  @override
  String get edit_event => 'Evenement bewerken';

  @override
  String get title_label => 'Titel';

  @override
  String get date_label => 'Datum';

  @override
  String get save => 'Opslaan';

  @override
  String get title_required => 'Titel is verplicht';

  @override
  String get search_hint => 'Zoek titel, beschrijving of datum';

  @override
  String get past_label => 'Verleden';

  @override
  String get upcoming_label => 'Aankomend';

  @override
  String get attention_title => 'Let op!';

  @override
  String get delete_all_events_warning =>
      'Deze actie verwijdert permanent al uw evenementen. Weet u het zeker?';

  @override
  String get delete_all_events_deleted => 'Alle evenementen zijn verwijderd';

  @override
  String get notifications => 'Meldingen';

  @override
  String get notifications_enabled => 'Herinneringen ingeschakeld';

  @override
  String get notifications_disabled => 'Herinneringen uitgeschakeld';

  @override
  String get language => 'Taal';

  @override
  String get delete_all_events_title => 'Verwijder alle evenementen';

  @override
  String get settings_title => 'Instellingen';

  @override
  String get theme => 'Thema';

  @override
  String get dark_mode => 'Donkere modus';

  @override
  String get light_mode => 'Lichte modus';

  @override
  String theme_changed(Object mode) {
    return 'Thema gewijzigd naar $mode';
  }

  @override
  String get about => 'Over';

  @override
  String version_label(Object version) {
    return 'Versie $version';
  }

  @override
  String get irreversible_action =>
      'Deze actie kan niet ongedaan worden gemaakt';

  @override
  String get made_with_love => 'Gemaakt met ❤️ om je leven te organiseren';

  @override
  String get nav_home => 'Start';

  @override
  String get nav_calendar => 'Agenda';

  @override
  String get nav_events => 'Evenementen';

  @override
  String get nav_settings => 'Instellingen';

  @override
  String get nav_world => 'Wereld';

  @override
  String get events_menu => 'Evenementen';

  @override
  String get calendar_menu => 'Agenda';

  @override
  String get loading_events => 'Evenementen laden...';

  @override
  String get months_january => 'Januari';

  @override
  String get months_february => 'Februari';

  @override
  String get months_march => 'Maart';

  @override
  String get months_april => 'April';

  @override
  String get months_may => 'Mei';

  @override
  String get months_june => 'Juni';

  @override
  String get months_july => 'Juli';

  @override
  String get months_august => 'Augustus';

  @override
  String get months_september => 'September';

  @override
  String get months_october => 'Oktober';

  @override
  String get months_november => 'November';

  @override
  String get months_december => 'December';

  @override
  String get create_first_event => 'Maak je eerste evenement met de knop';

  @override
  String get notificationSettingsTitle => 'Meldingsinstellingen';

  @override
  String get generalNotifications => 'Algemene meldingen';

  @override
  String get enableAllNotificationsSubtitle => 'Schakel alle meldingen in';

  @override
  String get hour => 'Uur';

  @override
  String get remindEvent => 'Herinner evenement:';

  @override
  String minutesBefore(Object minutes) {
    return '$minutes min voor';
  }

  @override
  String hoursBefore(Object hours) {
    return '${hours}h voor';
  }

  @override
  String get all => 'Alles';

  @override
  String get newEvent => 'Nieuw';

  @override
  String get confirmDeleteEventBody =>
      'Weet u zeker dat u dit evenement wilt verwijderen?';

  @override
  String get confirmDeleteEventBody2 => 'Wilt u dit evenement verwijderen?';

  @override
  String get no => 'Nee';

  @override
  String get yes => 'Ja';

  @override
  String get monday => 'Maandag';

  @override
  String get tuesday => 'Dinsdag';

  @override
  String get wednesday => 'Woensdag';

  @override
  String get thursday => 'Donderdag';

  @override
  String get friday => 'Vrijdag';

  @override
  String get schedule => 'ROOSTER';

  @override
  String get completed => 'voltooid';

  @override
  String get classes => 'lessen';

  @override
  String get addSubject => 'Vak toevoegen';

  @override
  String get tapEmptyCellToAdd =>
      'Tik op een lege cel om een vak toe te voegen';

  @override
  String get cleanScheduleConfirmation => 'Rooster wissen?';

  @override
  String get cleanScheduleBody =>
      'Dit verwijdert alle vakken uit het huidige rooster.';

  @override
  String get clean => 'Wissen';

  @override
  String get mySchedules => 'Mijn roosters';

  @override
  String get createNewSchedule => 'Nieuw rooster aanmaken';

  @override
  String get noSchedulesCreated => 'Je hebt geen roosters aangemaakt';

  @override
  String get tapPlusToCreate => 'Tik op + om er een te maken';

  @override
  String changingTo(Object scheduleName) {
    return 'Wisselen naar\n$scheduleName...';
  }

  @override
  String scheduleActivated(Object scheduleName) {
    return 'Rooster \"$scheduleName\" geactiveerd';
  }

  @override
  String errorChangingSchedule(Object error) {
    return 'Fout bij het wisselen van rooster: $error';
  }

  @override
  String get active => 'ACTIEF';

  @override
  String get noActiveSchedule => 'Je hebt geen actief rooster';

  @override
  String get createFirstSchedule => 'Maak je eerste rooster om te beginnen';

  @override
  String get createSchedule => 'Rooster aanmaken';

  @override
  String get deleteSubject => 'Vak verwijderen';

  @override
  String deleteSubjectConfirmation(Object subjectName) {
    return 'Verwijder $subjectName?';
  }

  @override
  String get recess => 'PAUZE';

  @override
  String get world_news => 'Wereldnieuws';

  @override
  String get error_loading_news => 'Fout bij het laden van nieuws';

  @override
  String get removed_from_favorites => 'Verwijderd uit favorieten';

  @override
  String get added_to_favorites => 'Toegevoegd aan favorieten';

  @override
  String get no_news_available => 'Geen nieuws beschikbaar';

  @override
  String get favorites_title => 'Favorieten';

  @override
  String get no_favorites => 'Je hebt nog geen favorieten';

  @override
  String get favorites_instructions =>
      'Voeg nieuws toe aan favorieten vanaf het hoofdscherm';

  @override
  String get no_title => 'Geen titel';

  @override
  String by_author(Object author) {
    return 'Door: $author';
  }

  @override
  String get user_not_found => 'Gebruiker niet gevonden';

  @override
  String get wrong_password => 'Onjuist wachtwoord';

  @override
  String get email_label => 'E-mail';

  @override
  String get ingresa_tu_correo => 'Voer uw e-mail in';

  @override
  String get ingresa_un_correo_valido => 'Voer een geldig e-mailadres in';

  @override
  String get password_label => 'Wachtwoord';

  @override
  String get ingresa_tu_contrasena => 'Voer uw wachtwoord in';

  @override
  String get minimo_6_caracteres => 'Minimaal 6 tekens';

  @override
  String get invalid_email => 'Ongeldig e-mailadres';

  @override
  String get login_success => 'Aanmelding geslaagd ✅';

  @override
  String get register_success => 'Gebruiker succesvol geregistreerd ✅';

  @override
  String get forgot_password => 'Wachtwoord vergeten?';

  @override
  String get no_account_register => 'Nog geen account? Registreer';

  @override
  String get no_account => 'Nog geen account?';

  @override
  String get register_now => 'Registreer';

  @override
  String get email_already_in_use => 'E-mailadres al in gebruik';

  @override
  String get weak_password => 'Zwak wachtwoord';

  @override
  String get already_have_account => 'Heeft u al een account? Aanmelden';

  @override
  String get forgot_password_message =>
      'Voer uw e-mail in en we sturen u een link om uw wachtwoord opnieuw in te stellen.';

  @override
  String get send_recovery_email => 'Herstel-e-mail verzenden';

  @override
  String get email_sent_title => 'E-mail verzonden!';

  @override
  String get email_sent_subtitle =>
      'Controleer uw inbox en volg de instructies.';

  @override
  String get welcome_back => 'Welkom terug!';

  @override
  String get welcome_title => 'Welkom bij Agenda AI';

  @override
  String get welcome_subtitle =>
      'Organiseer uw taken, examens en agenda intelligent.';

  @override
  String get start_session => 'Sessie starten';

  @override
  String get guest_entry => 'Als gast invoeren';

  @override
  String get event_created => '✅ Evenement aangemaakt';

  @override
  String event_created_body(Object title) {
    return 'Herinnering gepland voor \"$title\"';
  }

  @override
  String get event_created_success => 'Evenement succesvol aangemaakt';

  @override
  String get date_not_available => 'Datum niet beschikbaar';

  @override
  String get content_unavailable =>
      'Volledige inhoud niet beschikbaar. Bezoek de originele link om meer te lezen.';

  @override
  String get url_not_available_for_share => 'URL niet beschikbaar om te delen';

  @override
  String get share_label => 'Delen';

  @override
  String get remove_label => 'Verwijderen';

  @override
  String get comments_coming_soon => 'Reacties-functie binnenkort beschikbaar';

  @override
  String get comment_label => 'Reactie';
}
