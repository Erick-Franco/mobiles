// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'en';

  static String m0(count) => "${count} event(s) scheduled";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "appTitle": MessageLookupByLibrary.simpleMessage("Dynamic Agenda"),
    "calendar": MessageLookupByLibrary.simpleMessage("Calendar"),
    "cancel": MessageLookupByLibrary.simpleMessage("Cancel"),
    "changeSchedule": MessageLookupByLibrary.simpleMessage("Change schedule"),
    "clearSchedule": MessageLookupByLibrary.simpleMessage("Clear schedule"),
    "connectedSuccessfully": MessageLookupByLibrary.simpleMessage(
      "Connected successfully",
    ),
    "createEvent": MessageLookupByLibrary.simpleMessage("Create new event"),
    "createdSuccessfully": MessageLookupByLibrary.simpleMessage(
      "Created successfully",
    ),
    "delete": MessageLookupByLibrary.simpleMessage("Delete"),
    "deletedSuccessfully": MessageLookupByLibrary.simpleMessage(
      "Deleted successfully",
    ),
    "edit": MessageLookupByLibrary.simpleMessage("Edit"),
    "error": MessageLookupByLibrary.simpleMessage("Error"),
    "firebaseInitError": MessageLookupByLibrary.simpleMessage(
      "Firebase initialization error",
    ),
    "login": MessageLookupByLibrary.simpleMessage("Login"),
    "logout": MessageLookupByLibrary.simpleMessage("Logout"),
    "menu_change_schedule": MessageLookupByLibrary.simpleMessage(
      "Change schedule",
    ),
    "menu_clear_schedule": MessageLookupByLibrary.simpleMessage(
      "Clear schedule",
    ),
    "menu_new_schedule": MessageLookupByLibrary.simpleMessage("New schedule"),
    "menu_scan_qr": MessageLookupByLibrary.simpleMessage("Scan QR"),
    "menu_share_schedule": MessageLookupByLibrary.simpleMessage(
      "Share schedule",
    ),
    "newSchedule": MessageLookupByLibrary.simpleMessage("New schedule"),
    "noEvents": MessageLookupByLibrary.simpleMessage("No events"),
    "noEventsSubtitle": MessageLookupByLibrary.simpleMessage("on this date"),
    "ok": MessageLookupByLibrary.simpleMessage("OK"),
    "register": MessageLookupByLibrary.simpleMessage("Register"),
    "retry": MessageLookupByLibrary.simpleMessage("Retry"),
    "scanQr": MessageLookupByLibrary.simpleMessage("Scan QR"),
    "shareSchedule": MessageLookupByLibrary.simpleMessage("Share schedule"),
    "todayEventsCount": m0,
    "verifyingSession": MessageLookupByLibrary.simpleMessage(
      "Verifying session...",
    ),
  };
}
