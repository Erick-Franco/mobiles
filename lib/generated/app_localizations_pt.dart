// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Agenda Dinâmica';

  @override
  String get verifyingSession => 'Verificando sessão...';

  @override
  String get connectedSuccessfully => 'Conectado com sucesso';

  @override
  String get firebaseInitError => 'Erro na inicialização do Firebase';

  @override
  String get calendar => 'Calendário';

  @override
  String get selectLanguage => 'Selecionar idioma';

  @override
  String todayEventsCount(Object count) {
    return '$count evento(s) agendado(s)';
  }

  @override
  String get noEvents => 'Nenhum evento';

  @override
  String get noEventsSubtitle => 'nesta data';

  @override
  String get createEvent => 'Criar novo evento';

  @override
  String get edit => 'Editar';

  @override
  String get delete => 'Excluir';

  @override
  String get shareSchedule => 'Compartilhar horário';

  @override
  String get scanQr => 'Escanear QR';

  @override
  String get changeSchedule => 'Alterar horário';

  @override
  String get clearSchedule => 'Limpar horário';

  @override
  String get newSchedule => 'Novo horário';

  @override
  String get retry => 'Tentar novamente';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Cancelar';

  @override
  String get login => 'Entrar';

  @override
  String get google_login => 'Entrar com o Google';

  @override
  String get register => 'Registrar-se';

  @override
  String get logout => 'Sair';

  @override
  String get createdSuccessfully => 'Criado com sucesso';

  @override
  String get deletedSuccessfully => 'Excluído com sucesso';

  @override
  String get error => 'Erro';

  @override
  String get menu_change_schedule => 'Alterar horário';

  @override
  String get menu_clear_schedule => 'Limpar horário';

  @override
  String get menu_new_schedule => 'Novo horário';

  @override
  String get menu_share_schedule => 'Compartilhar horário';

  @override
  String get menu_scan_qr => 'Escanear QR';

  @override
  String get share_schedule_title => 'Compartilhar horário';

  @override
  String get share_by_link => 'Compartilhar por link';

  @override
  String get share_by_link_subtitle => 'Envie um link através de apps';

  @override
  String get generate_qr => 'Gerar código QR';

  @override
  String get generate_qr_subtitle => 'Mostre um QR para escanear';

  @override
  String get sharing_schedule => 'Compartilhando horário...';

  @override
  String get schedule_shared_success => 'Horário compartilhado com sucesso';

  @override
  String get generating_qr => 'Gerando código QR...';

  @override
  String get qr_generation_error => 'Erro ao gerar código QR';

  @override
  String get scan_this_qr_subtitle =>
      'Escaneie este código para importar o horário';

  @override
  String get see_all_events => 'Ver todos os eventos';

  @override
  String get today_label => 'Hoje:';

  @override
  String get description => 'Descrição';

  @override
  String get no_description => 'Sem descrição';

  @override
  String get error_showing_event_details =>
      'Erro ao mostrar detalhes do evento';

  @override
  String get cannot_navigate_to_events =>
      'Não é possível navegar para os eventos';

  @override
  String get navigation_error => 'Erro de navegação';

  @override
  String get delete_event_title => 'Excluir Evento';

  @override
  String delete_event_confirmation(Object title) {
    return 'Tem certeza de que deseja excluir \"$title\"?';
  }

  @override
  String get event_deleted_success => 'Evento excluído com sucesso';

  @override
  String get error_deleting_event => 'Erro ao excluir o evento';

  @override
  String get new_event => 'Novo evento';

  @override
  String get edit_event => 'Editar evento';

  @override
  String get title_label => 'Título';

  @override
  String get date_label => 'Data';

  @override
  String get save => 'Salvar';

  @override
  String get title_required => 'O título é obrigatório';

  @override
  String get search_hint => 'Buscar título, descrição ou data';

  @override
  String get past_label => 'Passado';

  @override
  String get upcoming_label => 'Próximo';

  @override
  String get attention_title => 'Atenção!';

  @override
  String get delete_all_events_warning =>
      'Esta ação excluirá todos os seus eventos permanentemente. Tem certeza?';

  @override
  String get delete_all_events_deleted => 'Todos os eventos foram excluídos';

  @override
  String get notifications => 'Notificações';

  @override
  String get notifications_enabled => 'Lembretes ativados';

  @override
  String get notifications_disabled => 'Lembretes desativados';

  @override
  String get language => 'Idioma';

  @override
  String get delete_all_events_title => 'Excluir todos os eventos';

  @override
  String get settings_title => 'Configurações';

  @override
  String get theme => 'Tema';

  @override
  String get dark_mode => 'Modo Escuro';

  @override
  String get light_mode => 'Modo Claro';

  @override
  String theme_changed(Object mode) {
    return 'Tema alterado para $mode';
  }

  @override
  String get about => 'Sobre';

  @override
  String version_label(Object version) {
    return 'Versão $version';
  }

  @override
  String get irreversible_action => 'Esta ação não pode ser desfeita';

  @override
  String get made_with_love => 'Feito com ❤️ para organizar sua vida';

  @override
  String get nav_home => 'Início';

  @override
  String get nav_calendar => 'Calendário';

  @override
  String get nav_events => 'Eventos';

  @override
  String get nav_settings => 'Configurações';

  @override
  String get nav_world => 'Mundo';

  @override
  String get events_menu => 'Eventos';

  @override
  String get calendar_menu => 'Calendário';

  @override
  String get loading_events => 'Carregando eventos...';

  @override
  String get months_january => 'janeiro';

  @override
  String get months_february => 'fevereiro';

  @override
  String get months_march => 'março';

  @override
  String get months_april => 'abril';

  @override
  String get months_may => 'maio';

  @override
  String get months_june => 'junho';

  @override
  String get months_july => 'julho';

  @override
  String get months_august => 'agosto';

  @override
  String get months_september => 'setembro';

  @override
  String get months_october => 'outubro';

  @override
  String get months_november => 'novembro';

  @override
  String get months_december => 'dezembro';

  @override
  String get create_first_event => 'Crie seu primeiro evento com o botão';

  @override
  String get notificationSettingsTitle => 'Configurações de Notificações';

  @override
  String get generalNotifications => 'Notificações gerais';

  @override
  String get enableAllNotificationsSubtitle => 'Ativar todas as notificações';

  @override
  String get hour => 'Hora';

  @override
  String get remindEvent => 'Lembrar evento:';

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
  String get newEvent => 'Novo';

  @override
  String get confirmDeleteEventBody =>
      'Tem certeza de que deseja excluir este evento?';

  @override
  String get confirmDeleteEventBody2 => 'Deseja excluir este evento?';

  @override
  String get no => 'Não';

  @override
  String get yes => 'Sim';

  @override
  String get monday => 'Segunda-feira';

  @override
  String get tuesday => 'Terça-feira';

  @override
  String get wednesday => 'Quarta-feira';

  @override
  String get thursday => 'Quinta-feira';

  @override
  String get friday => 'Sexta-feira';

  @override
  String get schedule => 'HORÁRIO';

  @override
  String get completed => 'concluído';

  @override
  String get classes => 'aulas';

  @override
  String get addSubject => 'Adicionar matéria';

  @override
  String get tapEmptyCellToAdd =>
      'Toque em qualquer célula vazia para adicionar uma matéria';

  @override
  String get cleanScheduleConfirmation => 'Limpar horário?';

  @override
  String get cleanScheduleBody =>
      'Isso removerá todas as matérias do horário atual.';

  @override
  String get clean => 'Limpar';

  @override
  String get mySchedules => 'Meus horários';

  @override
  String get createNewSchedule => 'Criar novo horário';

  @override
  String get noSchedulesCreated => 'Você não tem horários criados';

  @override
  String get tapPlusToCreate => 'Toque no botão + para criar um';

  @override
  String changingTo(Object scheduleName) {
    return 'Mudando para\\n$scheduleName...';
  }

  @override
  String scheduleActivated(Object scheduleName) {
    return 'Horário \"$scheduleName\" ativado';
  }

  @override
  String errorChangingSchedule(Object error) {
    return 'Erro ao alterar horário: $error';
  }

  @override
  String get active => 'ATIVO';

  @override
  String get noActiveSchedule => 'Você não tem um horário ativo';

  @override
  String get createFirstSchedule => 'Crie seu primeiro horário para começar';

  @override
  String get createSchedule => 'Criar Horário';

  @override
  String get deleteSubject => 'Excluir matéria';

  @override
  String deleteSubjectConfirmation(Object subjectName) {
    return 'Excluir $subjectName?';
  }

  @override
  String get recess => 'INTERVALO';

  @override
  String get world_news => 'Notícias do Mundo';

  @override
  String get error_loading_news => 'Erro ao carregar notícias';

  @override
  String get removed_from_favorites => 'Removido dos favoritos';

  @override
  String get added_to_favorites => 'Adicionado aos favoritos';

  @override
  String get no_news_available => 'Nenhuma notícia disponível';

  @override
  String get favorites_title => 'Favoritos';

  @override
  String get no_favorites => 'Você ainda não tem favoritos';

  @override
  String get favorites_instructions =>
      'Adicione notícias aos favoritos na tela principal';

  @override
  String get no_title => 'Sem título';

  @override
  String by_author(Object author) {
    return 'Por: $author';
  }

  @override
  String get user_not_found => 'Usuário não encontrado';

  @override
  String get wrong_password => 'Senha incorreta';

  @override
  String get email_label => 'E-mail';

  @override
  String get ingresa_tu_correo => 'Insira seu e-mail';

  @override
  String get ingresa_un_correo_valido => 'Insira um e-mail válido';

  @override
  String get password_label => 'Senha';

  @override
  String get ingresa_tu_contrasena => 'Insira sua senha';

  @override
  String get minimo_6_caracteres => 'Mínimo de 6 caracteres';

  @override
  String get invalid_email => 'E-mail inválido';

  @override
  String get login_success => 'Login bem-sucedido ✅';

  @override
  String get register_success => 'Usuário registrado com sucesso ✅';

  @override
  String get forgot_password => 'Esqueceu sua senha?';

  @override
  String get no_account_register => 'Não tem conta? Cadastre-se';

  @override
  String get no_account => 'Não tem conta?';

  @override
  String get register_now => 'Cadastre-se';

  @override
  String get email_already_in_use => 'O e-mail já está em uso';

  @override
  String get weak_password => 'A senha é muito fraca';

  @override
  String get already_have_account => 'Já tem uma conta? Faça login';

  @override
  String get forgot_password_message =>
      'Insira seu e-mail e enviaremos um link para redefinir sua senha.';

  @override
  String get send_recovery_email => 'Enviar e-mail de recuperação';

  @override
  String get email_sent_title => 'E-mail enviado!';

  @override
  String get email_sent_subtitle =>
      'Verifique sua caixa de entrada e siga as instruções.';

  @override
  String get welcome_back => 'Bem-vindo de volta!';

  @override
  String get welcome_title => 'Bem-vindo ao Agenda AI';

  @override
  String get welcome_subtitle =>
      'Organize suas tarefas, provas e calendário de forma inteligente.';

  @override
  String get start_session => 'Iniciar Sessão';

  @override
  String get guest_entry => 'Entrar como convidado';

  @override
  String get event_created => '✅ Evento criado';

  @override
  String event_created_body(Object title) {
    return 'Lembrete programado para \"$title\"';
  }

  @override
  String get event_created_success => 'Evento criado com sucesso';

  @override
  String get date_not_available => 'Data não disponível';

  @override
  String get content_unavailable =>
      'Conteúdo completo não disponível. Visite o link original para ler mais.';

  @override
  String get url_not_available_for_share =>
      'URL não disponível para compartilhamento';

  @override
  String get share_label => 'Compartilhar';

  @override
  String get remove_label => 'Remover';

  @override
  String get comments_coming_soon => 'Função de comentários em breve';

  @override
  String get comment_label => 'Comentar';
}
