// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Agenda Dinámica';

  @override
  String get verifyingSession => 'Verificando sesión...';

  @override
  String get connectedSuccessfully => 'Conectado exitosamente';

  @override
  String get firebaseInitError => 'Error de inicialización de Firebase';

  @override
  String get calendar => 'Calendario';

  @override
  String get selectLanguage => 'Seleccionar Idioma';

  @override
  String todayEventsCount(Object count) {
    return '$count evento(s) programado(s)';
  }

  @override
  String get noEvents => 'No hay eventos';

  @override
  String get noEventsSubtitle => 'en esta fecha';

  @override
  String get createEvent => 'Crear nuevo evento';

  @override
  String get edit => 'Editar';

  @override
  String get delete => 'Eliminar';

  @override
  String get shareSchedule => 'Compartir horario';

  @override
  String get scanQr => 'Escanear QR';

  @override
  String get changeSchedule => 'Cambiar horario';

  @override
  String get clearSchedule => 'Limpiar horario';

  @override
  String get newSchedule => 'Nuevo horario';

  @override
  String get retry => 'Reintentar';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Cancelar';

  @override
  String get login => 'Iniciar sesión';

  @override
  String get google_login => 'Iniciar sesión con Google';

  @override
  String get register => 'Registrar';

  @override
  String get logout => 'Cerrar sesión';

  @override
  String get createdSuccessfully => 'Creado exitosamente';

  @override
  String get deletedSuccessfully => 'Eliminado exitosamente';

  @override
  String get error => 'Error';

  @override
  String get menu_change_schedule => 'Cambiar horario';

  @override
  String get menu_clear_schedule => 'Limpiar horario';

  @override
  String get menu_new_schedule => 'Nuevo horario';

  @override
  String get menu_share_schedule => 'Compartir horario';

  @override
  String get menu_scan_qr => 'Escanear QR';

  @override
  String get share_schedule_title => 'Compartir horario';

  @override
  String get share_by_link => 'Compartir por link';

  @override
  String get share_by_link_subtitle => 'Envía un enlace a través de apps';

  @override
  String get generate_qr => 'Generar código QR';

  @override
  String get generate_qr_subtitle => 'Muestra un QR para escanear';

  @override
  String get sharing_schedule => 'Compartiendo horario...';

  @override
  String get schedule_shared_success => 'Horario compartido exitosamente';

  @override
  String get generating_qr => 'Generando código QR...';

  @override
  String get qr_generation_error => 'Error al generar código QR';

  @override
  String get scan_this_qr_subtitle =>
      'Escanea este código para importar el horario';

  @override
  String get see_all_events => 'Ver todos los eventos';

  @override
  String get today_label => 'Hoy:';

  @override
  String get description => 'Descripción';

  @override
  String get no_description => 'Sin descripción';

  @override
  String get error_showing_event_details =>
      'Error al mostrar detalles del evento';

  @override
  String get cannot_navigate_to_events => 'No se puede navegar a eventos';

  @override
  String get navigation_error => 'Error de navegación';

  @override
  String get delete_event_title => 'Eliminar Evento';

  @override
  String delete_event_confirmation(Object title) {
    return '¿Estás seguro de que quieres eliminar \"$title\"?';
  }

  @override
  String get event_deleted_success => 'Evento eliminado correctamente';

  @override
  String get error_deleting_event => 'Error al eliminar el evento';

  @override
  String get new_event => 'Nuevo evento';

  @override
  String get edit_event => 'Editar evento';

  @override
  String get title_label => 'Título';

  @override
  String get date_label => 'Fecha';

  @override
  String get save => 'Guardar';

  @override
  String get title_required => 'El título es obligatorio';

  @override
  String get search_hint => 'Buscar título, descripción o fecha';

  @override
  String get past_label => 'Pasado';

  @override
  String get upcoming_label => 'Próximo';

  @override
  String get attention_title => '¡Atención!';

  @override
  String get delete_all_events_warning =>
      'Esta acción eliminará todos tus eventos de forma permanente. ¿Estás seguro?';

  @override
  String get delete_all_events_deleted =>
      'Todos los eventos han sido eliminados';

  @override
  String get notifications => 'Notificaciones';

  @override
  String get notifications_enabled => 'Recordatorios activados';

  @override
  String get notifications_disabled => 'Recordatorios desactivados';

  @override
  String get language => 'Idioma';

  @override
  String get delete_all_events_title => 'Borrar todos los eventos';

  @override
  String get settings_title => 'Configuración';

  @override
  String get theme => 'Tema';

  @override
  String get dark_mode => 'Modo Oscuro';

  @override
  String get light_mode => 'Modo Claro';

  @override
  String theme_changed(Object mode) {
    return 'Tema cambiado a $mode';
  }

  @override
  String get about => 'Acerca de';

  @override
  String version_label(Object version) {
    return 'Versión $version';
  }

  @override
  String get irreversible_action => 'Esta acción no se puede deshacer';

  @override
  String get made_with_love => 'Hecho con ❤️ para organizar tu vida';

  @override
  String get nav_home => 'Inicio';

  @override
  String get nav_calendar => 'Calendario';

  @override
  String get nav_events => 'Eventos';

  @override
  String get nav_settings => 'Ajustes';

  @override
  String get nav_world => 'Mundo';

  @override
  String get events_menu => 'Eventos';

  @override
  String get calendar_menu => 'Calendario';

  @override
  String get loading_events => 'Cargando eventos...';

  @override
  String get months_january => 'enero';

  @override
  String get months_february => 'febrero';

  @override
  String get months_march => 'marzo';

  @override
  String get months_april => 'abril';

  @override
  String get months_may => 'mayo';

  @override
  String get months_june => 'junio';

  @override
  String get months_july => 'julio';

  @override
  String get months_august => 'agosto';

  @override
  String get months_september => 'septiembre';

  @override
  String get months_october => 'octubre';

  @override
  String get months_november => 'noviembre';

  @override
  String get months_december => 'diciembre';

  @override
  String get create_first_event => 'Crea tu primer evento con el botón';

  @override
  String get notificationSettingsTitle => 'Configuración de Notificaciones';

  @override
  String get generalNotifications => 'Notificaciones generales';

  @override
  String get enableAllNotificationsSubtitle =>
      'Activar todas las notificaciones';

  @override
  String get hour => 'Hora';

  @override
  String get remindEvent => 'Recordar evento:';

  @override
  String minutesBefore(Object minutes) {
    return '$minutes min antes';
  }

  @override
  String hoursBefore(Object hours) {
    return '${hours}h antes';
  }

  @override
  String get all => 'Todos';

  @override
  String get newEvent => 'Nuevo';

  @override
  String get confirmDeleteEventBody =>
      '¿Seguro que deseas eliminar este evento?';

  @override
  String get confirmDeleteEventBody2 => '¿Deseas eliminar este evento?';

  @override
  String get no => 'No';

  @override
  String get yes => 'Sí';

  @override
  String get monday => 'Lunes';

  @override
  String get tuesday => 'Martes';

  @override
  String get wednesday => 'Miércoles';

  @override
  String get thursday => 'Jueves';

  @override
  String get friday => 'Viernes';

  @override
  String get schedule => 'HORARIO';

  @override
  String get completed => 'completo';

  @override
  String get classes => 'clases';

  @override
  String get addSubject => 'Agregar materia';

  @override
  String get tapEmptyCellToAdd =>
      'Toca cualquier celda vacía para agregar una materia';

  @override
  String get cleanScheduleConfirmation => '¿Limpiar horario?';

  @override
  String get cleanScheduleBody =>
      'Esto eliminará todas las materias del horario actual.';

  @override
  String get clean => 'Limpiar';

  @override
  String get mySchedules => 'Mis horarios';

  @override
  String get createNewSchedule => 'Crear nuevo horario';

  @override
  String get noSchedulesCreated => 'No tienes horarios creados';

  @override
  String get tapPlusToCreate => 'Toca el botón + para crear uno';

  @override
  String changingTo(Object scheduleName) {
    return 'Cambiando a\\n$scheduleName...';
  }

  @override
  String scheduleActivated(Object scheduleName) {
    return 'Horario \\\"$scheduleName\\\" activado';
  }

  @override
  String errorChangingSchedule(Object error) {
    return 'Error al cambiar horario: $error';
  }

  @override
  String get active => 'ACTIVO';

  @override
  String get noActiveSchedule => 'No tienes un horario activo';

  @override
  String get createFirstSchedule => 'Crea tu primer horario para comenzar';

  @override
  String get createSchedule => 'Crear Horario';

  @override
  String get deleteSubject => 'Eliminar materia';

  @override
  String deleteSubjectConfirmation(Object subjectName) {
    return '¿Eliminar $subjectName?';
  }

  @override
  String get recess => 'RECREO';

  @override
  String get world_news => 'Noticias del Mundo';

  @override
  String get error_loading_news => 'Error al cargar noticias';

  @override
  String get removed_from_favorites => 'Eliminado de favoritos';

  @override
  String get added_to_favorites => 'Agregado a favoritos';

  @override
  String get no_news_available => 'No hay noticias disponibles';

  @override
  String get favorites_title => 'Favoritos';

  @override
  String get no_favorites => 'No tienes favoritos aún';

  @override
  String get favorites_instructions =>
      'Agrega noticias a favoritos desde la pantalla principal';

  @override
  String get no_title => 'Sin título';

  @override
  String by_author(Object author) {
    return 'Por: $author';
  }

  @override
  String get user_not_found => 'Usuario no encontrado';

  @override
  String get wrong_password => 'Contraseña incorrecta';

  @override
  String get email_label => 'Correo';

  @override
  String get ingresa_tu_correo => 'Ingresa tu correo';

  @override
  String get ingresa_un_correo_valido => 'Ingresa un correo válido';

  @override
  String get password_label => 'Contraseña';

  @override
  String get ingresa_tu_contrasena => 'Ingresa tu contraseña';

  @override
  String get minimo_6_caracteres => 'Mínimo 6 caracteres';

  @override
  String get invalid_email => 'Correo inválido';

  @override
  String get login_success => 'Inicio de sesión exitoso ✅';

  @override
  String get register_success => 'Usuario registrado correctamente ✅';

  @override
  String get forgot_password => '¿Olvidaste tu contraseña?';

  @override
  String get no_account_register => '¿No tienes cuenta? Regístrate';

  @override
  String get no_account => '¿No tienes cuenta?';

  @override
  String get register_now => 'Regístrate';

  @override
  String get email_already_in_use => 'El correo ya está en uso';

  @override
  String get weak_password => 'La contraseña es muy débil';

  @override
  String get already_have_account => '¿Ya tienes cuenta? Inicia sesión';

  @override
  String get forgot_password_message =>
      'Ingresa tu email y te enviaremos un enlace para restablecer tu contraseña.';

  @override
  String get send_recovery_email => 'Enviar Email de Recuperación';

  @override
  String get email_sent_title => '¡Email enviado!';

  @override
  String get email_sent_subtitle =>
      'Revisa tu bandeja de entrada y sigue las instrucciones.';

  @override
  String get welcome_back => '¡Bienvenido de vuelta!';

  @override
  String get welcome_title => 'Bienvenido a Agenda AI';

  @override
  String get welcome_subtitle =>
      'Organiza tus tareas, exámenes y calendario de forma inteligente.';

  @override
  String get start_session => 'Iniciar Sesión';

  @override
  String get guest_entry => 'Entrar como invitado';

  @override
  String get event_created => '✅ Evento creado';

  @override
  String event_created_body(Object title) {
    return 'Se programó recordatorio para \"$title\"';
  }

  @override
  String get event_created_success => 'Evento creado exitosamente';

  @override
  String get date_not_available => 'Fecha no disponible';

  @override
  String get content_unavailable =>
      'Contenido completo no disponible. Visita el enlace original para leer más.';

  @override
  String get url_not_available_for_share => 'URL no disponible para compartir';

  @override
  String get share_label => 'Compartir';

  @override
  String get remove_label => 'Quitar';

  @override
  String get comments_coming_soon => 'Función de comentarios próximamente';

  @override
  String get comment_label => 'Comentar';
}
