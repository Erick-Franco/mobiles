// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Dynamic Agenda';

  @override
  String get verifyingSession => 'Verifying session...';

  @override
  String get connectedSuccessfully => 'Connected successfully';

  @override
  String get firebaseInitError => 'Firebase initialization error';

  @override
  String get calendar => 'Calendar';

  @override
  String get selectLanguage => 'Select Language';

  @override
  String todayEventsCount(Object count) {
    return '$count event(s) scheduled';
  }

  @override
  String get noEvents => 'No events';

  @override
  String get noEventsSubtitle => 'on this date';

  @override
  String get createEvent => 'Create new event';

  @override
  String get edit => 'Edit';

  @override
  String get delete => 'Delete';

  @override
  String get shareSchedule => 'Share schedule';

  @override
  String get scanQr => 'Scan QR';

  @override
  String get changeSchedule => 'Change schedule';

  @override
  String get clearSchedule => 'Clear schedule';

  @override
  String get newSchedule => 'New schedule';

  @override
  String get retry => 'Retry';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Cancel';

  @override
  String get login => 'Login';

  @override
  String get google_login => 'Sign in with Google';

  @override
  String get register => 'Register';

  @override
  String get logout => 'Logout';

  @override
  String get createdSuccessfully => 'Created successfully';

  @override
  String get deletedSuccessfully => 'Deleted successfully';

  @override
  String get error => 'Error';

  @override
  String get menu_change_schedule => 'Change schedule';

  @override
  String get menu_clear_schedule => 'Clear schedule';

  @override
  String get menu_new_schedule => 'New schedule';

  @override
  String get menu_share_schedule => 'Share schedule';

  @override
  String get menu_scan_qr => 'Scan QR';

  @override
  String get share_schedule_title => 'Share schedule';

  @override
  String get share_by_link => 'Share by link';

  @override
  String get share_by_link_subtitle => 'Send a link via apps';

  @override
  String get generate_qr => 'Generate QR code';

  @override
  String get generate_qr_subtitle => 'Shows a QR to scan';

  @override
  String get sharing_schedule => 'Sharing schedule...';

  @override
  String get schedule_shared_success => 'Schedule shared successfully';

  @override
  String get generating_qr => 'Generating QR code...';

  @override
  String get qr_generation_error => 'Error generating QR';

  @override
  String get scan_this_qr_subtitle => 'Scan this code to import the schedule';

  @override
  String get see_all_events => 'View all events';

  @override
  String get today_label => 'Today:';

  @override
  String get description => 'Description';

  @override
  String get no_description => 'No description';

  @override
  String get error_showing_event_details => 'Error showing event details';

  @override
  String get cannot_navigate_to_events => 'Cannot navigate to events';

  @override
  String get navigation_error => 'Navigation error';

  @override
  String get delete_event_title => 'Delete Event';

  @override
  String delete_event_confirmation(Object title) {
    return 'Are you sure you want to delete \"$title\"?';
  }

  @override
  String get event_deleted_success => 'Event deleted successfully';

  @override
  String get error_deleting_event => 'Error deleting event';

  @override
  String get new_event => 'New event';

  @override
  String get edit_event => 'Edit event';

  @override
  String get title_label => 'Title';

  @override
  String get date_label => 'Date';

  @override
  String get save => 'Save';

  @override
  String get title_required => 'Title is required';

  @override
  String get search_hint => 'Search title, description or date';

  @override
  String get past_label => 'Past';

  @override
  String get upcoming_label => 'Upcoming';

  @override
  String get attention_title => 'Attention!';

  @override
  String get delete_all_events_warning =>
      'This action will permanently delete all your events. Are you sure?';

  @override
  String get delete_all_events_deleted => 'All events have been deleted';

  @override
  String get notifications => 'Notifications';

  @override
  String get notifications_enabled => 'Reminders enabled';

  @override
  String get notifications_disabled => 'Reminders disabled';

  @override
  String get language => 'Language';

  @override
  String get delete_all_events_title => 'Delete all events';

  @override
  String get settings_title => 'Settings';

  @override
  String get theme => 'Theme';

  @override
  String get dark_mode => 'Dark mode';

  @override
  String get light_mode => 'Light mode';

  @override
  String theme_changed(Object mode) {
    return 'Theme changed to $mode';
  }

  @override
  String get about => 'About';

  @override
  String version_label(Object version) {
    return 'Version $version';
  }

  @override
  String get irreversible_action => 'This action cannot be undone';

  @override
  String get made_with_love => 'Made with ❤️ to organize your life';

  @override
  String get nav_home => 'Home';

  @override
  String get nav_calendar => 'Calendar';

  @override
  String get nav_events => 'Events';

  @override
  String get nav_settings => 'Settings';

  @override
  String get nav_world => 'World';

  @override
  String get events_menu => 'Events';

  @override
  String get calendar_menu => 'Calendar';

  @override
  String get loading_events => 'Loading events...';

  @override
  String get months_january => 'January';

  @override
  String get months_february => 'February';

  @override
  String get months_march => 'March';

  @override
  String get months_april => 'April';

  @override
  String get months_may => 'May';

  @override
  String get months_june => 'June';

  @override
  String get months_july => 'July';

  @override
  String get months_august => 'August';

  @override
  String get months_september => 'September';

  @override
  String get months_october => 'October';

  @override
  String get months_november => 'November';

  @override
  String get months_december => 'December';

  @override
  String get create_first_event => 'Create your first event with the button';

  @override
  String get notificationSettingsTitle => 'Notification Settings';

  @override
  String get generalNotifications => 'General Notifications';

  @override
  String get enableAllNotificationsSubtitle => 'Enable all notifications';

  @override
  String get hour => 'Hour';

  @override
  String get remindEvent => 'Remind event:';

  @override
  String minutesBefore(Object minutes) {
    return '$minutes min before';
  }

  @override
  String hoursBefore(Object hours) {
    return '${hours}h before';
  }

  @override
  String get all => 'All';

  @override
  String get newEvent => 'New';

  @override
  String get confirmDeleteEventBody =>
      'Are you sure you want to delete this event?';

  @override
  String get confirmDeleteEventBody2 => 'Do you want to delete this event?';

  @override
  String get no => 'No';

  @override
  String get yes => 'Yes';

  @override
  String get monday => 'Monday';

  @override
  String get tuesday => 'Tuesday';

  @override
  String get wednesday => 'Wednesday';

  @override
  String get thursday => 'Thursday';

  @override
  String get friday => 'Friday';

  @override
  String get schedule => 'SCHEDULE';

  @override
  String get completed => 'completed';

  @override
  String get classes => 'classes';

  @override
  String get addSubject => 'Add subject';

  @override
  String get tapEmptyCellToAdd => 'Tap any empty cell to add a subject';

  @override
  String get cleanScheduleConfirmation => 'Clear schedule?';

  @override
  String get cleanScheduleBody =>
      'This will delete all subjects from the current schedule.';

  @override
  String get clean => 'Clear';

  @override
  String get mySchedules => 'My schedules';

  @override
  String get createNewSchedule => 'Create new schedule';

  @override
  String get noSchedulesCreated => 'You have no schedules created';

  @override
  String get tapPlusToCreate => 'Tap the + button to create one';

  @override
  String changingTo(Object scheduleName) {
    return 'Changing to\\n$scheduleName...';
  }

  @override
  String scheduleActivated(Object scheduleName) {
    return 'Schedule \\\"$scheduleName\\\" activated';
  }

  @override
  String errorChangingSchedule(Object error) {
    return 'Error changing schedule: $error';
  }

  @override
  String get active => 'ACTIVE';

  @override
  String get noActiveSchedule => 'You don\'t have an active schedule';

  @override
  String get createFirstSchedule => 'Create your first schedule to start';

  @override
  String get createSchedule => 'Create Schedule';

  @override
  String get deleteSubject => 'Delete subject';

  @override
  String deleteSubjectConfirmation(Object subjectName) {
    return 'Delete $subjectName?';
  }

  @override
  String get recess => 'RECESS';

  @override
  String get world_news => 'World News';

  @override
  String get error_loading_news => 'Error loading news';

  @override
  String get removed_from_favorites => 'Removed from favorites';

  @override
  String get added_to_favorites => 'Added to favorites';

  @override
  String get no_news_available => 'No news available';

  @override
  String get favorites_title => 'Favorites';

  @override
  String get no_favorites => 'You have no favorites yet';

  @override
  String get favorites_instructions =>
      'Add news to favorites from the main screen';

  @override
  String get no_title => 'No title';

  @override
  String by_author(Object author) {
    return 'By: $author';
  }

  @override
  String get user_not_found => 'User not found';

  @override
  String get wrong_password => 'Incorrect password';

  @override
  String get email_label => 'Email';

  @override
  String get ingresa_tu_correo => 'Enter your email';

  @override
  String get ingresa_un_correo_valido => 'Enter a valid email';

  @override
  String get password_label => 'Password';

  @override
  String get ingresa_tu_contrasena => 'Enter your password';

  @override
  String get minimo_6_caracteres => 'Minimum 6 characters';

  @override
  String get invalid_email => 'Invalid email';

  @override
  String get login_success => 'Login successful ✅';

  @override
  String get register_success => 'User registered successfully ✅';

  @override
  String get forgot_password => 'Forgot your password?';

  @override
  String get no_account_register => 'Don\'t have an account? Register';

  @override
  String get no_account => 'Don\'t have an account?';

  @override
  String get register_now => 'Register';

  @override
  String get email_already_in_use => 'Email already in use';

  @override
  String get weak_password => 'Weak password';

  @override
  String get already_have_account => 'Already have an account? Sign in';

  @override
  String get forgot_password_message =>
      'Enter your email and we\'ll send a link to reset your password.';

  @override
  String get send_recovery_email => 'Send recovery email';

  @override
  String get email_sent_title => 'Email sent!';

  @override
  String get email_sent_subtitle =>
      'Check your inbox and follow the instructions.';

  @override
  String get welcome_back => 'Welcome back!';

  @override
  String get welcome_title => 'Welcome to Agenda AI';

  @override
  String get welcome_subtitle =>
      'Organize your tasks, exams and calendar intelligently.';

  @override
  String get start_session => 'Start Session';

  @override
  String get guest_entry => 'Enter as guest';

  @override
  String get event_created => '✅ Event created';

  @override
  String event_created_body(Object title) {
    return 'Reminder scheduled for \"$title\"';
  }

  @override
  String get event_created_success => 'Event created successfully';

  @override
  String get date_not_available => 'Date not available';

  @override
  String get content_unavailable =>
      'Full content not available. Visit the original link to read more.';

  @override
  String get url_not_available_for_share => 'URL not available to share';

  @override
  String get share_label => 'Share';

  @override
  String get remove_label => 'Remove';

  @override
  String get comments_coming_soon => 'Comments feature coming soon';

  @override
  String get comment_label => 'Comment';
}
