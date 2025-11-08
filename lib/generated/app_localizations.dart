import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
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
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('it'),
    Locale('ja'),
    Locale('nl'),
    Locale('pt'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Dynamic Agenda'**
  String get appTitle;

  /// No description provided for @verifyingSession.
  ///
  /// In en, this message translates to:
  /// **'Verifying session...'**
  String get verifyingSession;

  /// No description provided for @connectedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Connected successfully'**
  String get connectedSuccessfully;

  /// No description provided for @firebaseInitError.
  ///
  /// In en, this message translates to:
  /// **'Firebase initialization error'**
  String get firebaseInitError;

  /// No description provided for @calendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get calendar;

  /// No description provided for @selectLanguage.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get selectLanguage;

  /// No description provided for @todayEventsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} event(s) scheduled'**
  String todayEventsCount(Object count);

  /// No description provided for @noEvents.
  ///
  /// In en, this message translates to:
  /// **'No events'**
  String get noEvents;

  /// No description provided for @noEventsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'on this date'**
  String get noEventsSubtitle;

  /// No description provided for @createEvent.
  ///
  /// In en, this message translates to:
  /// **'Create new event'**
  String get createEvent;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @shareSchedule.
  ///
  /// In en, this message translates to:
  /// **'Share schedule'**
  String get shareSchedule;

  /// No description provided for @scanQr.
  ///
  /// In en, this message translates to:
  /// **'Scan QR'**
  String get scanQr;

  /// No description provided for @changeSchedule.
  ///
  /// In en, this message translates to:
  /// **'Change schedule'**
  String get changeSchedule;

  /// No description provided for @clearSchedule.
  ///
  /// In en, this message translates to:
  /// **'Clear schedule'**
  String get clearSchedule;

  /// No description provided for @newSchedule.
  ///
  /// In en, this message translates to:
  /// **'New schedule'**
  String get newSchedule;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @google_login.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Google'**
  String get google_login;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @createdSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Created successfully'**
  String get createdSuccessfully;

  /// No description provided for @deletedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Deleted successfully'**
  String get deletedSuccessfully;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// No description provided for @menu_change_schedule.
  ///
  /// In en, this message translates to:
  /// **'Change schedule'**
  String get menu_change_schedule;

  /// No description provided for @menu_clear_schedule.
  ///
  /// In en, this message translates to:
  /// **'Clear schedule'**
  String get menu_clear_schedule;

  /// No description provided for @menu_new_schedule.
  ///
  /// In en, this message translates to:
  /// **'New schedule'**
  String get menu_new_schedule;

  /// No description provided for @menu_share_schedule.
  ///
  /// In en, this message translates to:
  /// **'Share schedule'**
  String get menu_share_schedule;

  /// No description provided for @menu_scan_qr.
  ///
  /// In en, this message translates to:
  /// **'Scan QR'**
  String get menu_scan_qr;

  /// No description provided for @share_schedule_title.
  ///
  /// In en, this message translates to:
  /// **'Share schedule'**
  String get share_schedule_title;

  /// No description provided for @share_by_link.
  ///
  /// In en, this message translates to:
  /// **'Share by link'**
  String get share_by_link;

  /// No description provided for @share_by_link_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Send a link via apps'**
  String get share_by_link_subtitle;

  /// No description provided for @generate_qr.
  ///
  /// In en, this message translates to:
  /// **'Generate QR code'**
  String get generate_qr;

  /// No description provided for @generate_qr_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Shows a QR to scan'**
  String get generate_qr_subtitle;

  /// No description provided for @sharing_schedule.
  ///
  /// In en, this message translates to:
  /// **'Sharing schedule...'**
  String get sharing_schedule;

  /// No description provided for @schedule_shared_success.
  ///
  /// In en, this message translates to:
  /// **'Schedule shared successfully'**
  String get schedule_shared_success;

  /// No description provided for @generating_qr.
  ///
  /// In en, this message translates to:
  /// **'Generating QR code...'**
  String get generating_qr;

  /// No description provided for @qr_generation_error.
  ///
  /// In en, this message translates to:
  /// **'Error generating QR'**
  String get qr_generation_error;

  /// No description provided for @scan_this_qr_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Scan this code to import the schedule'**
  String get scan_this_qr_subtitle;

  /// No description provided for @see_all_events.
  ///
  /// In en, this message translates to:
  /// **'View all events'**
  String get see_all_events;

  /// No description provided for @today_label.
  ///
  /// In en, this message translates to:
  /// **'Today:'**
  String get today_label;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @no_description.
  ///
  /// In en, this message translates to:
  /// **'No description'**
  String get no_description;

  /// No description provided for @error_showing_event_details.
  ///
  /// In en, this message translates to:
  /// **'Error showing event details'**
  String get error_showing_event_details;

  /// No description provided for @cannot_navigate_to_events.
  ///
  /// In en, this message translates to:
  /// **'Cannot navigate to events'**
  String get cannot_navigate_to_events;

  /// No description provided for @navigation_error.
  ///
  /// In en, this message translates to:
  /// **'Navigation error'**
  String get navigation_error;

  /// No description provided for @delete_event_title.
  ///
  /// In en, this message translates to:
  /// **'Delete Event'**
  String get delete_event_title;

  /// No description provided for @delete_event_confirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{title}\"?'**
  String delete_event_confirmation(Object title);

  /// No description provided for @event_deleted_success.
  ///
  /// In en, this message translates to:
  /// **'Event deleted successfully'**
  String get event_deleted_success;

  /// No description provided for @error_deleting_event.
  ///
  /// In en, this message translates to:
  /// **'Error deleting event'**
  String get error_deleting_event;

  /// No description provided for @new_event.
  ///
  /// In en, this message translates to:
  /// **'New event'**
  String get new_event;

  /// No description provided for @edit_event.
  ///
  /// In en, this message translates to:
  /// **'Edit event'**
  String get edit_event;

  /// No description provided for @title_label.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get title_label;

  /// No description provided for @date_label.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date_label;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @title_required.
  ///
  /// In en, this message translates to:
  /// **'Title is required'**
  String get title_required;

  /// No description provided for @search_hint.
  ///
  /// In en, this message translates to:
  /// **'Search title, description or date'**
  String get search_hint;

  /// No description provided for @past_label.
  ///
  /// In en, this message translates to:
  /// **'Past'**
  String get past_label;

  /// No description provided for @upcoming_label.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get upcoming_label;

  /// No description provided for @attention_title.
  ///
  /// In en, this message translates to:
  /// **'Attention!'**
  String get attention_title;

  /// No description provided for @delete_all_events_warning.
  ///
  /// In en, this message translates to:
  /// **'This action will permanently delete all your events. Are you sure?'**
  String get delete_all_events_warning;

  /// No description provided for @delete_all_events_deleted.
  ///
  /// In en, this message translates to:
  /// **'All events have been deleted'**
  String get delete_all_events_deleted;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @notifications_enabled.
  ///
  /// In en, this message translates to:
  /// **'Reminders enabled'**
  String get notifications_enabled;

  /// No description provided for @notifications_disabled.
  ///
  /// In en, this message translates to:
  /// **'Reminders disabled'**
  String get notifications_disabled;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @delete_all_events_title.
  ///
  /// In en, this message translates to:
  /// **'Delete all events'**
  String get delete_all_events_title;

  /// No description provided for @settings_title.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings_title;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @dark_mode.
  ///
  /// In en, this message translates to:
  /// **'Dark mode'**
  String get dark_mode;

  /// No description provided for @light_mode.
  ///
  /// In en, this message translates to:
  /// **'Light mode'**
  String get light_mode;

  /// No description provided for @theme_changed.
  ///
  /// In en, this message translates to:
  /// **'Theme changed to {mode}'**
  String theme_changed(Object mode);

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @version_label.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String version_label(Object version);

  /// No description provided for @irreversible_action.
  ///
  /// In en, this message translates to:
  /// **'This action cannot be undone'**
  String get irreversible_action;

  /// No description provided for @made_with_love.
  ///
  /// In en, this message translates to:
  /// **'Made with ❤️ to organize your life'**
  String get made_with_love;

  /// No description provided for @nav_home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get nav_home;

  /// No description provided for @nav_calendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get nav_calendar;

  /// No description provided for @nav_events.
  ///
  /// In en, this message translates to:
  /// **'Events'**
  String get nav_events;

  /// No description provided for @nav_settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get nav_settings;

  /// No description provided for @nav_world.
  ///
  /// In en, this message translates to:
  /// **'World'**
  String get nav_world;

  /// No description provided for @events_menu.
  ///
  /// In en, this message translates to:
  /// **'Events'**
  String get events_menu;

  /// No description provided for @calendar_menu.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get calendar_menu;

  /// No description provided for @loading_events.
  ///
  /// In en, this message translates to:
  /// **'Loading events...'**
  String get loading_events;

  /// No description provided for @months_january.
  ///
  /// In en, this message translates to:
  /// **'January'**
  String get months_january;

  /// No description provided for @months_february.
  ///
  /// In en, this message translates to:
  /// **'February'**
  String get months_february;

  /// No description provided for @months_march.
  ///
  /// In en, this message translates to:
  /// **'March'**
  String get months_march;

  /// No description provided for @months_april.
  ///
  /// In en, this message translates to:
  /// **'April'**
  String get months_april;

  /// No description provided for @months_may.
  ///
  /// In en, this message translates to:
  /// **'May'**
  String get months_may;

  /// No description provided for @months_june.
  ///
  /// In en, this message translates to:
  /// **'June'**
  String get months_june;

  /// No description provided for @months_july.
  ///
  /// In en, this message translates to:
  /// **'July'**
  String get months_july;

  /// No description provided for @months_august.
  ///
  /// In en, this message translates to:
  /// **'August'**
  String get months_august;

  /// No description provided for @months_september.
  ///
  /// In en, this message translates to:
  /// **'September'**
  String get months_september;

  /// No description provided for @months_october.
  ///
  /// In en, this message translates to:
  /// **'October'**
  String get months_october;

  /// No description provided for @months_november.
  ///
  /// In en, this message translates to:
  /// **'November'**
  String get months_november;

  /// No description provided for @months_december.
  ///
  /// In en, this message translates to:
  /// **'December'**
  String get months_december;

  /// No description provided for @create_first_event.
  ///
  /// In en, this message translates to:
  /// **'Create your first event with the button'**
  String get create_first_event;

  /// No description provided for @notificationSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notification Settings'**
  String get notificationSettingsTitle;

  /// No description provided for @generalNotifications.
  ///
  /// In en, this message translates to:
  /// **'General Notifications'**
  String get generalNotifications;

  /// No description provided for @enableAllNotificationsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enable all notifications'**
  String get enableAllNotificationsSubtitle;

  /// No description provided for @hour.
  ///
  /// In en, this message translates to:
  /// **'Hour'**
  String get hour;

  /// No description provided for @remindEvent.
  ///
  /// In en, this message translates to:
  /// **'Remind event:'**
  String get remindEvent;

  /// No description provided for @minutesBefore.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min before'**
  String minutesBefore(Object minutes);

  /// No description provided for @hoursBefore.
  ///
  /// In en, this message translates to:
  /// **'{hours}h before'**
  String hoursBefore(Object hours);

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @newEvent.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get newEvent;

  /// No description provided for @confirmDeleteEventBody.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this event?'**
  String get confirmDeleteEventBody;

  /// No description provided for @confirmDeleteEventBody2.
  ///
  /// In en, this message translates to:
  /// **'Do you want to delete this event?'**
  String get confirmDeleteEventBody2;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @monday.
  ///
  /// In en, this message translates to:
  /// **'Monday'**
  String get monday;

  /// No description provided for @tuesday.
  ///
  /// In en, this message translates to:
  /// **'Tuesday'**
  String get tuesday;

  /// No description provided for @wednesday.
  ///
  /// In en, this message translates to:
  /// **'Wednesday'**
  String get wednesday;

  /// No description provided for @thursday.
  ///
  /// In en, this message translates to:
  /// **'Thursday'**
  String get thursday;

  /// No description provided for @friday.
  ///
  /// In en, this message translates to:
  /// **'Friday'**
  String get friday;

  /// No description provided for @schedule.
  ///
  /// In en, this message translates to:
  /// **'SCHEDULE'**
  String get schedule;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'completed'**
  String get completed;

  /// No description provided for @classes.
  ///
  /// In en, this message translates to:
  /// **'classes'**
  String get classes;

  /// No description provided for @addSubject.
  ///
  /// In en, this message translates to:
  /// **'Add subject'**
  String get addSubject;

  /// No description provided for @tapEmptyCellToAdd.
  ///
  /// In en, this message translates to:
  /// **'Tap any empty cell to add a subject'**
  String get tapEmptyCellToAdd;

  /// No description provided for @cleanScheduleConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Clear schedule?'**
  String get cleanScheduleConfirmation;

  /// No description provided for @cleanScheduleBody.
  ///
  /// In en, this message translates to:
  /// **'This will delete all subjects from the current schedule.'**
  String get cleanScheduleBody;

  /// No description provided for @clean.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clean;

  /// No description provided for @mySchedules.
  ///
  /// In en, this message translates to:
  /// **'My schedules'**
  String get mySchedules;

  /// No description provided for @createNewSchedule.
  ///
  /// In en, this message translates to:
  /// **'Create new schedule'**
  String get createNewSchedule;

  /// No description provided for @noSchedulesCreated.
  ///
  /// In en, this message translates to:
  /// **'You have no schedules created'**
  String get noSchedulesCreated;

  /// No description provided for @tapPlusToCreate.
  ///
  /// In en, this message translates to:
  /// **'Tap the + button to create one'**
  String get tapPlusToCreate;

  /// No description provided for @changingTo.
  ///
  /// In en, this message translates to:
  /// **'Changing to\\n{scheduleName}...'**
  String changingTo(Object scheduleName);

  /// No description provided for @scheduleActivated.
  ///
  /// In en, this message translates to:
  /// **'Schedule \\\"{scheduleName}\\\" activated'**
  String scheduleActivated(Object scheduleName);

  /// No description provided for @errorChangingSchedule.
  ///
  /// In en, this message translates to:
  /// **'Error changing schedule: {error}'**
  String errorChangingSchedule(Object error);

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'ACTIVE'**
  String get active;

  /// No description provided for @noActiveSchedule.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have an active schedule'**
  String get noActiveSchedule;

  /// No description provided for @createFirstSchedule.
  ///
  /// In en, this message translates to:
  /// **'Create your first schedule to start'**
  String get createFirstSchedule;

  /// No description provided for @createSchedule.
  ///
  /// In en, this message translates to:
  /// **'Create Schedule'**
  String get createSchedule;

  /// No description provided for @deleteSubject.
  ///
  /// In en, this message translates to:
  /// **'Delete subject'**
  String get deleteSubject;

  /// No description provided for @deleteSubjectConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Delete {subjectName}?'**
  String deleteSubjectConfirmation(Object subjectName);

  /// No description provided for @recess.
  ///
  /// In en, this message translates to:
  /// **'RECESS'**
  String get recess;

  /// No description provided for @world_news.
  ///
  /// In en, this message translates to:
  /// **'World News'**
  String get world_news;

  /// No description provided for @error_loading_news.
  ///
  /// In en, this message translates to:
  /// **'Error loading news'**
  String get error_loading_news;

  /// No description provided for @removed_from_favorites.
  ///
  /// In en, this message translates to:
  /// **'Removed from favorites'**
  String get removed_from_favorites;

  /// No description provided for @added_to_favorites.
  ///
  /// In en, this message translates to:
  /// **'Added to favorites'**
  String get added_to_favorites;

  /// No description provided for @no_news_available.
  ///
  /// In en, this message translates to:
  /// **'No news available'**
  String get no_news_available;

  /// No description provided for @favorites_title.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favorites_title;

  /// No description provided for @no_favorites.
  ///
  /// In en, this message translates to:
  /// **'You have no favorites yet'**
  String get no_favorites;

  /// No description provided for @favorites_instructions.
  ///
  /// In en, this message translates to:
  /// **'Add news to favorites from the main screen'**
  String get favorites_instructions;

  /// No description provided for @no_title.
  ///
  /// In en, this message translates to:
  /// **'No title'**
  String get no_title;

  /// No description provided for @by_author.
  ///
  /// In en, this message translates to:
  /// **'By: {author}'**
  String by_author(Object author);

  /// No description provided for @user_not_found.
  ///
  /// In en, this message translates to:
  /// **'User not found'**
  String get user_not_found;

  /// No description provided for @wrong_password.
  ///
  /// In en, this message translates to:
  /// **'Incorrect password'**
  String get wrong_password;

  /// No description provided for @email_label.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email_label;

  /// No description provided for @ingresa_tu_correo.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get ingresa_tu_correo;

  /// No description provided for @ingresa_un_correo_valido.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email'**
  String get ingresa_un_correo_valido;

  /// No description provided for @password_label.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password_label;

  /// No description provided for @ingresa_tu_contrasena.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get ingresa_tu_contrasena;

  /// No description provided for @minimo_6_caracteres.
  ///
  /// In en, this message translates to:
  /// **'Minimum 6 characters'**
  String get minimo_6_caracteres;

  /// No description provided for @invalid_email.
  ///
  /// In en, this message translates to:
  /// **'Invalid email'**
  String get invalid_email;

  /// No description provided for @login_success.
  ///
  /// In en, this message translates to:
  /// **'Login successful ✅'**
  String get login_success;

  /// No description provided for @register_success.
  ///
  /// In en, this message translates to:
  /// **'User registered successfully ✅'**
  String get register_success;

  /// No description provided for @forgot_password.
  ///
  /// In en, this message translates to:
  /// **'Forgot your password?'**
  String get forgot_password;

  /// No description provided for @no_account_register.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? Register'**
  String get no_account_register;

  /// No description provided for @no_account.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get no_account;

  /// No description provided for @register_now.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register_now;

  /// No description provided for @email_already_in_use.
  ///
  /// In en, this message translates to:
  /// **'Email already in use'**
  String get email_already_in_use;

  /// No description provided for @weak_password.
  ///
  /// In en, this message translates to:
  /// **'Weak password'**
  String get weak_password;

  /// No description provided for @already_have_account.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Sign in'**
  String get already_have_account;

  /// No description provided for @forgot_password_message.
  ///
  /// In en, this message translates to:
  /// **'Enter your email and we\'ll send a link to reset your password.'**
  String get forgot_password_message;

  /// No description provided for @send_recovery_email.
  ///
  /// In en, this message translates to:
  /// **'Send recovery email'**
  String get send_recovery_email;

  /// No description provided for @email_sent_title.
  ///
  /// In en, this message translates to:
  /// **'Email sent!'**
  String get email_sent_title;

  /// No description provided for @email_sent_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Check your inbox and follow the instructions.'**
  String get email_sent_subtitle;

  /// No description provided for @welcome_back.
  ///
  /// In en, this message translates to:
  /// **'Welcome back!'**
  String get welcome_back;

  /// No description provided for @welcome_title.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Agenda AI'**
  String get welcome_title;

  /// No description provided for @welcome_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Organize your tasks, exams and calendar intelligently.'**
  String get welcome_subtitle;

  /// No description provided for @start_session.
  ///
  /// In en, this message translates to:
  /// **'Start Session'**
  String get start_session;

  /// No description provided for @guest_entry.
  ///
  /// In en, this message translates to:
  /// **'Enter as guest'**
  String get guest_entry;

  /// No description provided for @event_created.
  ///
  /// In en, this message translates to:
  /// **'✅ Event created'**
  String get event_created;

  /// No description provided for @event_created_body.
  ///
  /// In en, this message translates to:
  /// **'Reminder scheduled for \"{title}\"'**
  String event_created_body(Object title);

  /// No description provided for @event_created_success.
  ///
  /// In en, this message translates to:
  /// **'Event created successfully'**
  String get event_created_success;

  /// No description provided for @date_not_available.
  ///
  /// In en, this message translates to:
  /// **'Date not available'**
  String get date_not_available;

  /// No description provided for @content_unavailable.
  ///
  /// In en, this message translates to:
  /// **'Full content not available. Visit the original link to read more.'**
  String get content_unavailable;

  /// No description provided for @url_not_available_for_share.
  ///
  /// In en, this message translates to:
  /// **'URL not available to share'**
  String get url_not_available_for_share;

  /// No description provided for @share_label.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share_label;

  /// No description provided for @remove_label.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove_label;

  /// No description provided for @comments_coming_soon.
  ///
  /// In en, this message translates to:
  /// **'Comments feature coming soon'**
  String get comments_coming_soon;

  /// No description provided for @comment_label.
  ///
  /// In en, this message translates to:
  /// **'Comment'**
  String get comment_label;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'de',
    'en',
    'es',
    'fr',
    'it',
    'ja',
    'nl',
    'pt',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'nl':
      return AppLocalizationsNl();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
