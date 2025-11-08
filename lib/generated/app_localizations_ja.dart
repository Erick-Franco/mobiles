// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'ダイナミックアジェンダ';

  @override
  String get verifyingSession => 'セッションを確認中...';

  @override
  String get connectedSuccessfully => '正常に接続されました';

  @override
  String get firebaseInitError => 'Firebase 初期化エラー';

  @override
  String get calendar => 'カレンダー';

  @override
  String get selectLanguage => '言語を選択';

  @override
  String todayEventsCount(Object count) {
    return '本日 $count 件のイベントがあります';
  }

  @override
  String get noEvents => 'イベントがありません';

  @override
  String get noEventsSubtitle => 'この日には予定がありません';

  @override
  String get createEvent => '新しいイベントを作成';

  @override
  String get edit => '編集';

  @override
  String get delete => '削除';

  @override
  String get shareSchedule => 'スケジュールを共有';

  @override
  String get scanQr => 'QRコードをスキャン';

  @override
  String get changeSchedule => 'スケジュールを変更';

  @override
  String get clearSchedule => 'スケジュールをクリア';

  @override
  String get newSchedule => '新しいスケジュール';

  @override
  String get retry => '再試行';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'キャンセル';

  @override
  String get login => 'ログイン';

  @override
  String get google_login => 'Sign in with Google';

  @override
  String get register => '登録';

  @override
  String get logout => 'ログアウト';

  @override
  String get createdSuccessfully => '正常に作成されました';

  @override
  String get deletedSuccessfully => '正常に削除されました';

  @override
  String get error => 'エラー';

  @override
  String get menu_change_schedule => 'スケジュールを変更';

  @override
  String get menu_clear_schedule => 'スケジュールをクリア';

  @override
  String get menu_new_schedule => '新しいスケジュール';

  @override
  String get menu_share_schedule => 'スケジュールを共有';

  @override
  String get menu_scan_qr => 'QRコードをスキャン';

  @override
  String get share_schedule_title => 'スケジュールを共有';

  @override
  String get share_by_link => 'リンクで共有';

  @override
  String get share_by_link_subtitle => 'アプリを通じてリンクを送信';

  @override
  String get generate_qr => 'QRコードを生成';

  @override
  String get generate_qr_subtitle => 'スキャン用のQRコードを表示';

  @override
  String get sharing_schedule => 'スケジュールを共有中...';

  @override
  String get schedule_shared_success => 'スケジュールが正常に共有されました';

  @override
  String get generating_qr => 'QRコードを生成中...';

  @override
  String get qr_generation_error => 'QRコードの生成エラー';

  @override
  String get scan_this_qr_subtitle => 'このコードをスキャンしてスケジュールをインポート';

  @override
  String get see_all_events => 'すべてのイベントを見る';

  @override
  String get today_label => '今日:';

  @override
  String get description => '説明';

  @override
  String get no_description => '説明なし';

  @override
  String get error_showing_event_details => 'イベントの詳細を表示できません';

  @override
  String get cannot_navigate_to_events => 'イベントに移動できません';

  @override
  String get navigation_error => 'ナビゲーションエラー';

  @override
  String get delete_event_title => 'イベントを削除';

  @override
  String delete_event_confirmation(Object title) {
    return '\"$title\" を削除してもよろしいですか？';
  }

  @override
  String get event_deleted_success => 'イベントが削除されました';

  @override
  String get error_deleting_event => 'イベントの削除中にエラーが発生しました';

  @override
  String get new_event => '新しいイベント';

  @override
  String get edit_event => 'イベントを編集';

  @override
  String get title_label => 'タイトル';

  @override
  String get date_label => '日付';

  @override
  String get save => '保存';

  @override
  String get title_required => 'タイトルは必須です';

  @override
  String get search_hint => 'タイトル、説明、日付で検索';

  @override
  String get past_label => '過去';

  @override
  String get upcoming_label => '今後';

  @override
  String get attention_title => '注意！';

  @override
  String get delete_all_events_warning => 'この操作はすべてのイベントを完全に削除します。本当に続行しますか？';

  @override
  String get delete_all_events_deleted => 'すべてのイベントが削除されました';

  @override
  String get notifications => '通知';

  @override
  String get notifications_enabled => 'リマインダーが有効です';

  @override
  String get notifications_disabled => 'リマインダーが無効です';

  @override
  String get language => '言語';

  @override
  String get delete_all_events_title => 'すべてのイベントを削除';

  @override
  String get settings_title => '設定';

  @override
  String get theme => 'テーマ';

  @override
  String get dark_mode => 'ダークモード';

  @override
  String get light_mode => 'ライトモード';

  @override
  String theme_changed(Object mode) {
    return '$mode にテーマを変更しました';
  }

  @override
  String get about => 'アプリについて';

  @override
  String version_label(Object version) {
    return 'バージョン $version';
  }

  @override
  String get irreversible_action => 'この操作は元に戻せません';

  @override
  String get made_with_love => '❤️ で作られた、あなたの生活を整理するために';

  @override
  String get nav_home => 'ホーム';

  @override
  String get nav_calendar => 'カレンダー';

  @override
  String get nav_events => 'イベント';

  @override
  String get nav_settings => '設定';

  @override
  String get nav_world => '世界';

  @override
  String get events_menu => 'イベント';

  @override
  String get calendar_menu => 'カレンダー';

  @override
  String get loading_events => 'イベントを読み込み中...';

  @override
  String get months_january => '1月';

  @override
  String get months_february => '2月';

  @override
  String get months_march => '3月';

  @override
  String get months_april => '4月';

  @override
  String get months_may => '5月';

  @override
  String get months_june => '6月';

  @override
  String get months_july => '7月';

  @override
  String get months_august => '8月';

  @override
  String get months_september => '9月';

  @override
  String get months_october => '10月';

  @override
  String get months_november => '11月';

  @override
  String get months_december => '12月';

  @override
  String get create_first_event => 'ボタンを使って最初のイベントを作成';

  @override
  String get notificationSettingsTitle => '通知設定';

  @override
  String get generalNotifications => '一般通知';

  @override
  String get enableAllNotificationsSubtitle => 'すべての通知を有効にする';

  @override
  String get hour => '時間';

  @override
  String get remindEvent => 'イベントをリマインド：';

  @override
  String minutesBefore(Object minutes) {
    return '$minutes 分前';
  }

  @override
  String hoursBefore(Object hours) {
    return '$hours 時間前';
  }

  @override
  String get all => 'すべて';

  @override
  String get newEvent => '新規';

  @override
  String get confirmDeleteEventBody => 'このイベントを削除してもよろしいですか？';

  @override
  String get confirmDeleteEventBody2 => 'イベントを削除しますか？';

  @override
  String get no => 'いいえ';

  @override
  String get yes => 'はい';

  @override
  String get monday => '月曜日';

  @override
  String get tuesday => '火曜日';

  @override
  String get wednesday => '水曜日';

  @override
  String get thursday => '木曜日';

  @override
  String get friday => '金曜日';

  @override
  String get schedule => 'スケジュール';

  @override
  String get completed => '完了';

  @override
  String get classes => '授業';

  @override
  String get addSubject => '科目を追加';

  @override
  String get tapEmptyCellToAdd => '空のセルをタップして科目を追加';

  @override
  String get cleanScheduleConfirmation => 'スケジュールをクリアしますか？';

  @override
  String get cleanScheduleBody => '現在のスケジュールからすべての科目が削除されます。';

  @override
  String get clean => 'クリア';

  @override
  String get mySchedules => 'マイスケジュール';

  @override
  String get createNewSchedule => '新しいスケジュールを作成';

  @override
  String get noSchedulesCreated => 'スケジュールが作成されていません';

  @override
  String get tapPlusToCreate => '＋ボタンをタップして作成';

  @override
  String changingTo(Object scheduleName) {
    return '$scheduleName に切り替え中...';
  }

  @override
  String scheduleActivated(Object scheduleName) {
    return 'スケジュール \"$scheduleName\" が有効になりました';
  }

  @override
  String errorChangingSchedule(Object error) {
    return 'スケジュール変更エラー: $error';
  }

  @override
  String get active => 'アクティブ';

  @override
  String get noActiveSchedule => 'アクティブなスケジュールがありません';

  @override
  String get createFirstSchedule => '最初のスケジュールを作成して開始';

  @override
  String get createSchedule => 'スケジュールを作成';

  @override
  String get deleteSubject => '科目を削除';

  @override
  String deleteSubjectConfirmation(Object subjectName) {
    return '$subjectName を削除しますか？';
  }

  @override
  String get recess => '休憩';

  @override
  String get world_news => '世界のニュース';

  @override
  String get error_loading_news => 'ニュースの読み込みエラー';

  @override
  String get removed_from_favorites => 'お気に入りから削除';

  @override
  String get added_to_favorites => 'お気に入りに追加';

  @override
  String get no_news_available => '利用可能なニュースはありません';

  @override
  String get favorites_title => 'お気に入り';

  @override
  String get no_favorites => 'お気に入りがまだありません';

  @override
  String get favorites_instructions => 'メイン画面からニュースをお気に入りに追加できます';

  @override
  String get no_title => 'タイトルなし';

  @override
  String by_author(Object author) {
    return '著者: $author';
  }

  @override
  String get user_not_found => 'ユーザーが見つかりません';

  @override
  String get wrong_password => 'パスワードが間違っています';

  @override
  String get email_label => 'メールアドレス';

  @override
  String get ingresa_tu_correo => 'メールアドレスを入力';

  @override
  String get ingresa_un_correo_valido => '有効なメールアドレスを入力';

  @override
  String get password_label => 'パスワード';

  @override
  String get ingresa_tu_contrasena => 'パスワードを入力';

  @override
  String get minimo_6_caracteres => '最低6文字';

  @override
  String get invalid_email => '無効なメールアドレス';

  @override
  String get login_success => 'ログイン成功 ✅';

  @override
  String get register_success => '登録完了 ✅';

  @override
  String get forgot_password => 'パスワードをお忘れですか？';

  @override
  String get no_account_register => 'アカウントがありませんか？ 登録する';

  @override
  String get no_account => 'アカウントがありませんか？';

  @override
  String get register_now => '登録する';

  @override
  String get email_already_in_use => 'このメールは既に使用されています';

  @override
  String get weak_password => 'パスワードが弱すぎます';

  @override
  String get already_have_account => 'すでにアカウントをお持ちですか？ ログイン';

  @override
  String get forgot_password_message => 'メールを入力すると、パスワード再設定リンクを送信します。';

  @override
  String get send_recovery_email => '回復メールを送信';

  @override
  String get email_sent_title => 'メールを送信しました！';

  @override
  String get email_sent_subtitle => '受信ボックスを確認し、指示に従ってください。';

  @override
  String get welcome_back => 'おかえりなさい！';

  @override
  String get welcome_title => 'Agenda AI へようこそ';

  @override
  String get welcome_subtitle => 'タスク、試験、予定をスマートに整理しよう。';

  @override
  String get start_session => 'セッションを開始';

  @override
  String get guest_entry => 'ゲストとして入る';

  @override
  String get event_created => '✅ イベントが作成されました';

  @override
  String event_created_body(Object title) {
    return '\"$title\" のリマインダーが設定されました';
  }

  @override
  String get event_created_success => 'イベントが正常に作成されました';

  @override
  String get date_not_available => '利用できない日付';

  @override
  String get content_unavailable => '完全な内容は利用できません。元のリンクで読むことができます。';

  @override
  String get url_not_available_for_share => '共有可能なURLがありません';

  @override
  String get share_label => '共有';

  @override
  String get remove_label => '削除';

  @override
  String get comments_coming_soon => 'コメント機能は近日公開予定';

  @override
  String get comment_label => 'コメント';
}
