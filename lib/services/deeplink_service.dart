// lib/services/deeplink_service.dart
import 'dart:async';
import 'package:app_links/app_links.dart';
import 'dynamic_links_service.dart';

typedef DeeplinkHandler = Future<void> Function(String type, String id);

class DeeplinkService {
  static final DeeplinkService _instance = DeeplinkService._internal();
  static DeeplinkHandler? _handler;

  late AppLinks _appLinks;
  late StreamSubscription _deepLinkSubscription;
  bool _initialized = false;

  factory DeeplinkService() {
    return _instance;
  }

  DeeplinkService._internal();

  /// Inicializa el servicio de deeplinks
  static Future<void> initialize(DeeplinkHandler handler) async {
    _handler = handler;
    await _instance._initializeDeeplinks();
  }

  Future<void> _initializeDeeplinks() async {
    if (_initialized) return;
    _initialized = true;

    print('🔗 Inicializando servicio de deeplinks con app_links...');

    _appLinks = AppLinks();

    try {
      // Procesar el deeplink inicial (si la app se abrió desde un link)
      final initialUri = await _appLinks.getInitialAppLink();
      if (initialUri != null) {
        print('🔗 Deeplink inicial detectado: $initialUri');
        await _handleDeeplink(initialUri.toString());
      }
    } catch (e) {
      print('❌ Error al obtener deeplink inicial: $e');
    }

    // Escuchar deeplinks mientras la app está en primer plano
    _deepLinkSubscription = _appLinks.uriLinkStream.listen(
      (uri) {
        print('🔗 Deeplink recibido en primer plano: $uri');
        _handleDeeplink(uri.toString());
      },
      onError: (err) {
        print('❌ Error en deeplink stream: $err');
      },
    );
  }

  /// Maneja un deeplink
  static Future<void> _handleDeeplink(String link) async {
    print('🔗 Procesando deeplink: $link');

    try {
      // Parsear el URL
      final uri = Uri.parse(link);

      // Usar DynamicLinksService para procesar el deeplink
      final params = DynamicLinksService.procesarDeeplink(uri);

      if (params == null) {
        print('⚠️ No se pudieron procesar los parámetros del deeplink');
        return;
      }

      final type = params['type']!;
      final id = params['id']!;

      print('✅ Deeplink procesado: tipo=$type, id=$id');

      // Llamar al handler si está registrado
      if (_handler != null) {
        await _handler!(type, id);
      }
    } catch (e) {
      print('❌ Error al procesar deeplink: $e');
    }
  }

  /// Limpiar recursos
  void dispose() {
    _deepLinkSubscription.cancel();
    _initialized = false;
  }
}
