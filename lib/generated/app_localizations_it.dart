// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'Agenda dinamica';

  @override
  String get verifyingSession => 'Verifica sessione...';

  @override
  String get connectedSuccessfully => 'Connesso con successo';

  @override
  String get firebaseInitError => 'Errore inizializzazione Firebase';

  @override
  String get calendar => 'Calendario';

  @override
  String get selectLanguage => 'Seleziona lingua';

  @override
  String todayEventsCount(Object count) {
    return '$count evento(i) programmato(i)';
  }

  @override
  String get noEvents => 'Nessun evento';

  @override
  String get noEventsSubtitle => 'in questa data';

  @override
  String get createEvent => 'Crea nuovo evento';

  @override
  String get edit => 'Modifica';

  @override
  String get delete => 'Elimina';

  @override
  String get shareSchedule => 'Condividi orario';

  @override
  String get scanQr => 'Scansiona QR';

  @override
  String get changeSchedule => 'Cambia orario';

  @override
  String get clearSchedule => 'Cancella orario';

  @override
  String get newSchedule => 'Nuovo orario';

  @override
  String get retry => 'Riprova';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Annulla';

  @override
  String get login => 'Accedi';

  @override
  String get google_login => 'Sign in with Google';

  @override
  String get register => 'Registrati';

  @override
  String get logout => 'Disconnetti';

  @override
  String get createdSuccessfully => 'Creato con successo';

  @override
  String get deletedSuccessfully => 'Eliminato con successo';

  @override
  String get error => 'Errore';

  @override
  String get menu_change_schedule => 'Cambia orario';

  @override
  String get menu_clear_schedule => 'Cancella orario';

  @override
  String get menu_new_schedule => 'Nuovo orario';

  @override
  String get menu_share_schedule => 'Condividi orario';

  @override
  String get menu_scan_qr => 'Scansiona QR';

  @override
  String get share_schedule_title => 'Condividi orario';

  @override
  String get share_by_link => 'Condividi tramite link';

  @override
  String get share_by_link_subtitle => 'Invia un link tramite app';

  @override
  String get generate_qr => 'Genera codice QR';

  @override
  String get generate_qr_subtitle => 'Mostra un QR da scansionare';

  @override
  String get sharing_schedule => 'Condivisione orario...';

  @override
  String get schedule_shared_success => 'Orario condiviso con successo';

  @override
  String get generating_qr => 'Generazione codice QR...';

  @override
  String get qr_generation_error => 'Errore nella generazione del QR';

  @override
  String get scan_this_qr_subtitle =>
      'Scansiona questo codice per importare l\'orario';

  @override
  String get see_all_events => 'Visualizza tutti gli eventi';

  @override
  String get today_label => 'Oggi:';

  @override
  String get description => 'Descrizione';

  @override
  String get no_description => 'Nessuna descrizione';

  @override
  String get error_showing_event_details =>
      'Errore durante la visualizzazione dei dettagli dell\'evento';

  @override
  String get cannot_navigate_to_events => 'Impossibile navigare agli eventi';

  @override
  String get navigation_error => 'Errore di navigazione';

  @override
  String get delete_event_title => 'Elimina evento';

  @override
  String delete_event_confirmation(Object title) {
    return 'Sei sicuro di voler eliminare \"$title\"?';
  }

  @override
  String get event_deleted_success => 'Evento eliminato con successo';

  @override
  String get error_deleting_event =>
      'Errore durante l\'eliminazione dell\'evento';

  @override
  String get new_event => 'Nuovo evento';

  @override
  String get edit_event => 'Modifica evento';

  @override
  String get title_label => 'Titolo';

  @override
  String get date_label => 'Data';

  @override
  String get save => 'Salva';

  @override
  String get title_required => 'Il titolo è obbligatorio';

  @override
  String get search_hint => 'Cerca titolo, descrizione o data';

  @override
  String get past_label => 'Passato';

  @override
  String get upcoming_label => 'In arrivo';

  @override
  String get attention_title => 'Attenzione!';

  @override
  String get delete_all_events_warning =>
      'Questa azione eliminerà permanentemente tutti i tuoi eventi. Sei sicuro?';

  @override
  String get delete_all_events_deleted =>
      'Tutti gli eventi sono stati eliminati';

  @override
  String get notifications => 'Notifiche';

  @override
  String get notifications_enabled => 'Promemoria abilitati';

  @override
  String get notifications_disabled => 'Promemoria disabilitati';

  @override
  String get language => 'Lingua';

  @override
  String get delete_all_events_title => 'Elimina tutti gli eventi';

  @override
  String get settings_title => 'Impostazioni';

  @override
  String get theme => 'Tema';

  @override
  String get dark_mode => 'Modalità scura';

  @override
  String get light_mode => 'Modalità chiara';

  @override
  String theme_changed(Object mode) {
    return 'Tema cambiato in $mode';
  }

  @override
  String get about => 'Informazioni';

  @override
  String version_label(Object version) {
    return 'Versione $version';
  }

  @override
  String get irreversible_action => 'Questa azione non può essere annullata';

  @override
  String get made_with_love => 'Fatto con ❤️ per organizzare la tua vita';

  @override
  String get nav_home => 'Home';

  @override
  String get nav_calendar => 'Calendario';

  @override
  String get nav_events => 'Eventi';

  @override
  String get nav_settings => 'Impostazioni';

  @override
  String get nav_world => 'Mondo';

  @override
  String get events_menu => 'Eventi';

  @override
  String get calendar_menu => 'Calendario';

  @override
  String get loading_events => 'Caricamento eventi...';

  @override
  String get months_january => 'Gennaio';

  @override
  String get months_february => 'Febbraio';

  @override
  String get months_march => 'Marzo';

  @override
  String get months_april => 'Aprile';

  @override
  String get months_may => 'Maggio';

  @override
  String get months_june => 'Giugno';

  @override
  String get months_july => 'Luglio';

  @override
  String get months_august => 'Agosto';

  @override
  String get months_september => 'Settembre';

  @override
  String get months_october => 'Ottobre';

  @override
  String get months_november => 'Novembre';

  @override
  String get months_december => 'Dicembre';

  @override
  String get create_first_event => 'Crea il tuo primo evento con il pulsante';

  @override
  String get notificationSettingsTitle => 'Impostazioni notifiche';

  @override
  String get generalNotifications => 'Notifiche generali';

  @override
  String get enableAllNotificationsSubtitle => 'Abilita tutte le notifiche';

  @override
  String get hour => 'Ora';

  @override
  String get remindEvent => 'Ricorda evento:';

  @override
  String minutesBefore(Object minutes) {
    return '$minutes min prima';
  }

  @override
  String hoursBefore(Object hours) {
    return '${hours}h prima';
  }

  @override
  String get all => 'Tutti';

  @override
  String get newEvent => 'Nuovo';

  @override
  String get confirmDeleteEventBody =>
      'Sei sicuro di voler eliminare questo evento?';

  @override
  String get confirmDeleteEventBody2 => 'Vuoi eliminare questo evento?';

  @override
  String get no => 'No';

  @override
  String get yes => 'Sì';

  @override
  String get monday => 'Lunedì';

  @override
  String get tuesday => 'Martedì';

  @override
  String get wednesday => 'Mercoledì';

  @override
  String get thursday => 'Giovedì';

  @override
  String get friday => 'Venerdì';

  @override
  String get schedule => 'ORARIO';

  @override
  String get completed => 'completato';

  @override
  String get classes => 'lezioni';

  @override
  String get addSubject => 'Aggiungi materia';

  @override
  String get tapEmptyCellToAdd =>
      'Tocca una cella vuota per aggiungere una materia';

  @override
  String get cleanScheduleConfirmation => 'Cancella orario?';

  @override
  String get cleanScheduleBody =>
      'Questo eliminerà tutte le materie dall\'orario corrente.';

  @override
  String get clean => 'Cancella';

  @override
  String get mySchedules => 'I miei orari';

  @override
  String get createNewSchedule => 'Crea nuovo orario';

  @override
  String get noSchedulesCreated => 'Non hai orari creati';

  @override
  String get tapPlusToCreate => 'Tocca + per crearne uno';

  @override
  String changingTo(Object scheduleName) {
    return 'Cambiando in\n$scheduleName...';
  }

  @override
  String scheduleActivated(Object scheduleName) {
    return 'Orario \"$scheduleName\" attivato';
  }

  @override
  String errorChangingSchedule(Object error) {
    return 'Errore durante il cambio orario: $error';
  }

  @override
  String get active => 'ATTIVO';

  @override
  String get noActiveSchedule => 'Non hai un orario attivo';

  @override
  String get createFirstSchedule => 'Crea il tuo primo orario per iniziare';

  @override
  String get createSchedule => 'Crea orario';

  @override
  String get deleteSubject => 'Elimina materia';

  @override
  String deleteSubjectConfirmation(Object subjectName) {
    return 'Elimina $subjectName?';
  }

  @override
  String get recess => 'RICREO';

  @override
  String get world_news => 'Notizie dal mondo';

  @override
  String get error_loading_news =>
      'Errore durante il caricamento delle notizie';

  @override
  String get removed_from_favorites => 'Rimosso dai preferiti';

  @override
  String get added_to_favorites => 'Aggiunto ai preferiti';

  @override
  String get no_news_available => 'Nessuna notizia disponibile';

  @override
  String get favorites_title => 'Preferiti';

  @override
  String get no_favorites => 'Non hai ancora preferiti';

  @override
  String get favorites_instructions =>
      'Aggiungi notizie ai preferiti dalla schermata principale';

  @override
  String get no_title => 'Nessun titolo';

  @override
  String by_author(Object author) {
    return 'Di: $author';
  }

  @override
  String get user_not_found => 'Utente non trovato';

  @override
  String get wrong_password => 'Password errata';

  @override
  String get email_label => 'Email';

  @override
  String get ingresa_tu_correo => 'Inserisci la tua email';

  @override
  String get ingresa_un_correo_valido => 'Inserisci un\'email valida';

  @override
  String get password_label => 'Password';

  @override
  String get ingresa_tu_contrasena => 'Inserisci la tua password';

  @override
  String get minimo_6_caracteres => 'Minimo 6 caratteri';

  @override
  String get invalid_email => 'Email non valida';

  @override
  String get login_success => 'Accesso effettuato ✅';

  @override
  String get register_success => 'Utente registrato con successo ✅';

  @override
  String get forgot_password => 'Hai dimenticato la password?';

  @override
  String get no_account_register => 'Non hai un account? Registrati';

  @override
  String get no_account => 'Non hai un account?';

  @override
  String get register_now => 'Registrati';

  @override
  String get email_already_in_use => 'Email già in uso';

  @override
  String get weak_password => 'Password debole';

  @override
  String get already_have_account => 'Hai già un account? Accedi';

  @override
  String get forgot_password_message =>
      'Inserisci la tua email e ti invieremo un link per reimpostare la password.';

  @override
  String get send_recovery_email => 'Invia email di recupero';

  @override
  String get email_sent_title => 'Email inviata!';

  @override
  String get email_sent_subtitle =>
      'Controlla la tua casella di posta e segui le istruzioni.';

  @override
  String get welcome_back => 'Bentornato!';

  @override
  String get welcome_title => 'Benvenuto in Agenda AI';

  @override
  String get welcome_subtitle =>
      'Organizza i tuoi compiti, esami e calendario in modo intelligente.';

  @override
  String get start_session => 'Avvia sessione';

  @override
  String get guest_entry => 'Entra come ospite';

  @override
  String get event_created => '✅ Evento creato';

  @override
  String event_created_body(Object title) {
    return 'Promemoria programmato per \"$title\"';
  }

  @override
  String get event_created_success => 'Evento creato con successo';

  @override
  String get date_not_available => 'Data non disponibile';

  @override
  String get content_unavailable =>
      'Contenuto completo non disponibile. Visita il link originale per leggere di più.';

  @override
  String get url_not_available_for_share =>
      'URL non disponibile per la condivisione';

  @override
  String get share_label => 'Condividi';

  @override
  String get remove_label => 'Rimuovi';

  @override
  String get comments_coming_soon => 'Funzionalità commenti in arrivo';

  @override
  String get comment_label => 'Commento';
}
