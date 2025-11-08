// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Agenda Dynamique';

  @override
  String get verifyingSession => 'Vérification de la session...';

  @override
  String get connectedSuccessfully => 'Connecté avec succès';

  @override
  String get firebaseInitError => 'Erreur d\'initialisation de Firebase';

  @override
  String get calendar => 'Calendrier';

  @override
  String get selectLanguage => 'Sélectionner la langue';

  @override
  String todayEventsCount(Object count) {
    return '$count événement(s) prévu(s)';
  }

  @override
  String get noEvents => 'Aucun événement';

  @override
  String get noEventsSubtitle => 'à cette date';

  @override
  String get createEvent => 'Créer un nouvel événement';

  @override
  String get edit => 'Modifier';

  @override
  String get delete => 'Supprimer';

  @override
  String get shareSchedule => 'Partager l\'emploi du temps';

  @override
  String get scanQr => 'Scanner le QR';

  @override
  String get changeSchedule => 'Changer d\'emploi du temps';

  @override
  String get clearSchedule => 'Effacer l\'emploi du temps';

  @override
  String get newSchedule => 'Nouvel emploi du temps';

  @override
  String get retry => 'Réessayer';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Annuler';

  @override
  String get login => 'Se connecter';

  @override
  String get google_login => 'Sign in with Google';

  @override
  String get register => 'S\'inscrire';

  @override
  String get logout => 'Se déconnecter';

  @override
  String get createdSuccessfully => 'Créé avec succès';

  @override
  String get deletedSuccessfully => 'Supprimé avec succès';

  @override
  String get error => 'Erreur';

  @override
  String get menu_change_schedule => 'Changer d\'emploi du temps';

  @override
  String get menu_clear_schedule => 'Effacer l\'emploi du temps';

  @override
  String get menu_new_schedule => 'Nouvel emploi du temps';

  @override
  String get menu_share_schedule => 'Partager l\'emploi du temps';

  @override
  String get menu_scan_qr => 'Scanner le QR';

  @override
  String get share_schedule_title => 'Partager l\'emploi du temps';

  @override
  String get share_by_link => 'Partager par lien';

  @override
  String get share_by_link_subtitle => 'Envoyer un lien via des applications';

  @override
  String get generate_qr => 'Générer un code QR';

  @override
  String get generate_qr_subtitle => 'Afficher un QR à scanner';

  @override
  String get sharing_schedule => 'Partage de l\'emploi du temps...';

  @override
  String get schedule_shared_success => 'Emploi du temps partagé avec succès';

  @override
  String get generating_qr => 'Génération du code QR...';

  @override
  String get qr_generation_error => 'Erreur lors de la génération du QR';

  @override
  String get scan_this_qr_subtitle =>
      'Scannez ce code pour importer l\'emploi du temps';

  @override
  String get see_all_events => 'Voir tous les événements';

  @override
  String get today_label => 'Aujourd\'hui :';

  @override
  String get description => 'Description';

  @override
  String get no_description => 'Pas de description';

  @override
  String get error_showing_event_details =>
      'Erreur lors de l\'affichage des détails de l\'événement';

  @override
  String get cannot_navigate_to_events =>
      'Impossible d\'accéder aux événements';

  @override
  String get navigation_error => 'Erreur de navigation';

  @override
  String get delete_event_title => 'Supprimer l\'événement';

  @override
  String delete_event_confirmation(Object title) {
    return 'Êtes-vous sûr de vouloir supprimer \"$title\" ?';
  }

  @override
  String get event_deleted_success => 'Événement supprimé avec succès';

  @override
  String get error_deleting_event =>
      'Erreur lors de la suppression de l\'événement';

  @override
  String get new_event => 'Nouvel événement';

  @override
  String get edit_event => 'Modifier l\'événement';

  @override
  String get title_label => 'Titre';

  @override
  String get date_label => 'Date';

  @override
  String get save => 'Enregistrer';

  @override
  String get title_required => 'Le titre est obligatoire';

  @override
  String get search_hint => 'Rechercher un titre, une description ou une date';

  @override
  String get past_label => 'Passé';

  @override
  String get upcoming_label => 'À venir';

  @override
  String get attention_title => 'Attention !';

  @override
  String get delete_all_events_warning =>
      'Cette action supprimera définitivement tous vos événements. Êtes-vous sûr ?';

  @override
  String get delete_all_events_deleted =>
      'Tous les événements ont été supprimés';

  @override
  String get notifications => 'Notifications';

  @override
  String get notifications_enabled => 'Rappels activés';

  @override
  String get notifications_disabled => 'Rappels désactivés';

  @override
  String get language => 'Langue';

  @override
  String get delete_all_events_title => 'Supprimer tous les événements';

  @override
  String get settings_title => 'Paramètres';

  @override
  String get theme => 'Thème';

  @override
  String get dark_mode => 'Mode sombre';

  @override
  String get light_mode => 'Mode clair';

  @override
  String theme_changed(Object mode) {
    return 'Thème changé en $mode';
  }

  @override
  String get about => 'À propos';

  @override
  String version_label(Object version) {
    return 'Version $version';
  }

  @override
  String get irreversible_action => 'Cette action est irréversible';

  @override
  String get made_with_love => 'Fait avec ❤️ pour organiser votre vie';

  @override
  String get nav_home => 'Accueil';

  @override
  String get nav_calendar => 'Calendrier';

  @override
  String get nav_events => 'Événements';

  @override
  String get nav_settings => 'Paramètres';

  @override
  String get nav_world => 'Monde';

  @override
  String get events_menu => 'Événements';

  @override
  String get calendar_menu => 'Calendrier';

  @override
  String get loading_events => 'Chargement des événements...';

  @override
  String get months_january => 'janvier';

  @override
  String get months_february => 'février';

  @override
  String get months_march => 'mars';

  @override
  String get months_april => 'avril';

  @override
  String get months_may => 'mai';

  @override
  String get months_june => 'juin';

  @override
  String get months_july => 'juillet';

  @override
  String get months_august => 'août';

  @override
  String get months_september => 'septembre';

  @override
  String get months_october => 'octobre';

  @override
  String get months_november => 'novembre';

  @override
  String get months_december => 'décembre';

  @override
  String get create_first_event =>
      'Créez votre premier événement avec le bouton';

  @override
  String get notificationSettingsTitle => 'Paramètres des notifications';

  @override
  String get generalNotifications => 'Notifications générales';

  @override
  String get enableAllNotificationsSubtitle =>
      'Activer toutes les notifications';

  @override
  String get hour => 'Heure';

  @override
  String get remindEvent => 'Rappel de l\'événement :';

  @override
  String minutesBefore(Object minutes) {
    return '$minutes min avant';
  }

  @override
  String hoursBefore(Object hours) {
    return '${hours}h avant';
  }

  @override
  String get all => 'Tous';

  @override
  String get newEvent => 'Nouveau';

  @override
  String get confirmDeleteEventBody =>
      'Êtes-vous sûr de vouloir supprimer cet événement ?';

  @override
  String get confirmDeleteEventBody2 => 'Voulez-vous supprimer cet événement ?';

  @override
  String get no => 'Non';

  @override
  String get yes => 'Oui';

  @override
  String get monday => 'Lundi';

  @override
  String get tuesday => 'Mardi';

  @override
  String get wednesday => 'Mercredi';

  @override
  String get thursday => 'Jeudi';

  @override
  String get friday => 'Vendredi';

  @override
  String get schedule => 'EMPLOI DU TEMPS';

  @override
  String get completed => 'terminé';

  @override
  String get classes => 'cours';

  @override
  String get addSubject => 'Ajouter une matière';

  @override
  String get tapEmptyCellToAdd =>
      'Touchez une cellule vide pour ajouter une matière';

  @override
  String get cleanScheduleConfirmation => 'Effacer l\'emploi du temps ?';

  @override
  String get cleanScheduleBody =>
      'Cela supprimera toutes les matières de l\'emploi du temps actuel.';

  @override
  String get clean => 'Effacer';

  @override
  String get mySchedules => 'Mes emplois du temps';

  @override
  String get createNewSchedule => 'Créer un nouvel emploi du temps';

  @override
  String get noSchedulesCreated => 'Vous n\'avez pas encore d\'emploi du temps';

  @override
  String get tapPlusToCreate => 'Touchez le bouton + pour en créer un';

  @override
  String changingTo(Object scheduleName) {
    return 'Changement vers\\n$scheduleName...';
  }

  @override
  String scheduleActivated(Object scheduleName) {
    return 'Emploi du temps \\\"$scheduleName\\\" activé';
  }

  @override
  String errorChangingSchedule(Object error) {
    return 'Erreur lors du changement d\'emploi du temps : $error';
  }

  @override
  String get active => 'ACTIF';

  @override
  String get noActiveSchedule => 'Vous n\'avez pas d\'emploi du temps actif';

  @override
  String get createFirstSchedule =>
      'Créez votre premier emploi du temps pour commencer';

  @override
  String get createSchedule => 'Créer un emploi du temps';

  @override
  String get deleteSubject => 'Supprimer la matière';

  @override
  String deleteSubjectConfirmation(Object subjectName) {
    return 'Supprimer $subjectName ?';
  }

  @override
  String get recess => 'RÉCRÉATION';

  @override
  String get world_news => 'Actualités du monde';

  @override
  String get error_loading_news => 'Erreur lors du chargement des actualités';

  @override
  String get removed_from_favorites => 'Retiré des favoris';

  @override
  String get added_to_favorites => 'Ajouté aux favoris';

  @override
  String get no_news_available => 'Aucune actualité disponible';

  @override
  String get favorites_title => 'Favoris';

  @override
  String get no_favorites => 'Vous n\'avez pas encore de favoris';

  @override
  String get favorites_instructions =>
      'Ajoutez des actualités aux favoris depuis l\'écran principal';

  @override
  String get no_title => 'Sans titre';

  @override
  String by_author(Object author) {
    return 'Par : $author';
  }

  @override
  String get user_not_found => 'Utilisateur non trouvé';

  @override
  String get wrong_password => 'Mot de passe incorrect';

  @override
  String get email_label => 'Email';

  @override
  String get ingresa_tu_correo => 'Entrez votre email';

  @override
  String get ingresa_un_correo_valido => 'Entrez un email valide';

  @override
  String get password_label => 'Mot de passe';

  @override
  String get ingresa_tu_contrasena => 'Entrez votre mot de passe';

  @override
  String get minimo_6_caracteres => 'Minimum 6 caractères';

  @override
  String get invalid_email => 'Email invalide';

  @override
  String get login_success => 'Connexion réussie ✅';

  @override
  String get register_success => 'Utilisateur enregistré avec succès ✅';

  @override
  String get forgot_password => 'Mot de passe oublié ?';

  @override
  String get no_account_register => 'Pas de compte ? Inscrivez-vous';

  @override
  String get no_account => 'Pas de compte ?';

  @override
  String get register_now => 'Inscrivez-vous';

  @override
  String get email_already_in_use => 'L\'email est déjà utilisé';

  @override
  String get weak_password => 'Le mot de passe est trop faible';

  @override
  String get already_have_account =>
      'Vous avez déjà un compte ? Connectez-vous';

  @override
  String get forgot_password_message =>
      'Entrez votre email et nous vous enverrons un lien pour réinitialiser votre mot de passe.';

  @override
  String get send_recovery_email => 'Envoyer un email de récupération';

  @override
  String get email_sent_title => 'Email envoyé !';

  @override
  String get email_sent_subtitle =>
      'Vérifiez votre boîte de réception et suivez les instructions.';

  @override
  String get welcome_back => 'Bon retour !';

  @override
  String get welcome_title => 'Bienvenue sur Agenda AI';

  @override
  String get welcome_subtitle =>
      'Organisez vos tâches, examens et calendrier intelligemment.';

  @override
  String get start_session => 'Démarrer la session';

  @override
  String get guest_entry => 'Entrer en invité';

  @override
  String get event_created => '✅ Événement créé';

  @override
  String event_created_body(Object title) {
    return 'Rappel programmé pour \"$title\"';
  }

  @override
  String get event_created_success => 'Événement créé avec succès';

  @override
  String get date_not_available => 'Date non disponible';

  @override
  String get content_unavailable =>
      'Contenu complet non disponible. Visitez le lien original pour en savoir plus.';

  @override
  String get url_not_available_for_share =>
      'URL non disponible pour le partage';

  @override
  String get share_label => 'Partager';

  @override
  String get remove_label => 'Retirer';

  @override
  String get comments_coming_soon =>
      'Fonction de commentaires bientôt disponible';

  @override
  String get comment_label => 'Commenter';
}
