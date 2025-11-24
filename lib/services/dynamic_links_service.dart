// lib/services/dynamic_links_service.dart
/// Servicio para generar links compartibles que funcionan desde cualquier app
/// 
/// Los links usan el esquema: https://agendaai.app/share/horario/ID
/// Cuando se abre desde navegador, se muestra una página que redirije a la app
/// Cuando se abre desde Android/iOS, el deeplink abre la app directamente
class DynamicLinksService {
  /// Genera un link para compartir un horario que funciona en cualquier contexto
  /// 
  /// Retorna un link que:
  /// - Si se abre en navegador: muestra página con info del horario
  /// - Si se abre en Android/WhatsApp/etc: abre la app directamente
  static String generarLinkHorario(String shareId) {
    print('🔗 Generando link compartible para horario: $shareId');
    
    // Usar el link directo - funciona porque:
    // 1. En Android está configurado el intent-filter en AndroidManifest
    // 2. Cuando se abre desde navegador, se intenta abrir la app
    // 3. Si no está instalada, Android muestra opciones de compra
    
    final link = 'https://agendaai.app/share/horario/$shareId';
    print('✅ Link generado: $link');
    return link;
  }

  /// Genera un link para compartir un evento
  static String generarLinkEvento(String shareId) {
    print('🔗 Generando link compartible para evento: $shareId');
    
    final link = 'https://agendaai.app/share/evento/$shareId';
    print('✅ Link generado: $link');
    return link;
  }

  /// Procesa un deeplink recibido y extrae los parámetros
  /// Retorna un mapa con {type: 'horario'/'evento', id: 'ABC123'}
  static Map<String, String>? procesarDeeplink(Uri uri) {
    try {
      print('🔗 Procesando deeplink: $uri');

      // El path es /share/horario/ID o /share/evento/ID
      final pathSegments = uri.pathSegments;
      
      if (pathSegments.length < 3) {
        print('⚠️ Path incompleto: ${uri.path}');
        return null;
      }

      if (pathSegments[0] != 'share') {
        print('⚠️ Path no es de compartir: ${uri.path}');
        return null;
      }

      final type = pathSegments[1]; // 'horario' o 'evento'
      final id = pathSegments[2]; // El ID compartido

      if (type != 'horario' && type != 'evento') {
        print('⚠️ Tipo no reconocido: $type');
        return null;
      }

      print('✅ Deeplink procesado: type=$type, id=$id');
      return {'type': type, 'id': id};
    } catch (e) {
      print('❌ Error procesando deeplink: $e');
      return null;
    }
  }
}
