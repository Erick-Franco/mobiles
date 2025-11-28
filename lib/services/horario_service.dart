// lib/services/horario_service.dart - VERSION CON DEBUG Y VALIDACIONES
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/horario.dart';

class HorarioService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  static final FirebaseAuth _auth = FirebaseAuth.instance;

  // Referencia a la colección de horarios
  static CollectionReference get _horariosCollection =>
      _firestore.collection('horarios');

  // Normalizar nombres de día: aceptamos español o inglés y devolvemos la forma
  // Normalizar nombres de día: aceptamos muchas traducciones (soportadas en
  // las ARB de la app) y devolvemos la forma canónica en español utilizada
  // internamente ('Lunes', 'Martes', ...). También aceptamos índices numéricos
  // como '0'..'6' y los mapeamos al día correspondiente.
  static String _toCanonicalDia(String dia) {
    final diasEsp = [
      'Lunes',
      'Martes',
      'Miércoles',
      'Jueves',
      'Viernes',
      'Sábado',
      'Domingo',
    ];

    // Traducciones en inglés
    final diasEng = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];

    // Francés
    final diasFr = [
      'Lundi',
      'Mardi',
      'Mercredi',
      'Jeudi',
      'Vendredi',
      'Samedi',
      'Dimanche',
    ];

    // Portugués (pt-BR / pt-PT)
    final diasPt = [
      'Segunda-feira',
      'Terça-feira',
      'Quarta-feira',
      'Quinta-feira',
      'Sexta-feira',
      'Sábado',
      'Domingo',
    ];

    // Japonés
    final diasJa = ['月曜日', '火曜日', '水曜日', '木曜日', '金曜日', '土曜日', '日曜日'];

    // Alemán
    final diasDe = [
      'Montag',
      'Dienstag',
      'Mittwoch',
      'Donnerstag',
      'Freitag',
      'Samstag',
      'Sonntag',
    ];

    // Italiano
    final diasIt = [
      'Lunedì',
      'Martedì',
      'Mercoledì',
      'Giovedì',
      'Venerdì',
      'Sabato',
      'Domenica',
    ];

    // Holandés
    final diasNl = [
      'Maandag',
      'Dinsdag',
      'Woensdag',
      'Donderdag',
      'Vrijdag',
      'Zaterdag',
      'Zondag',
    ];

    final lower = dia.trim().toLowerCase();

    // Si es un índice numérico, mapear directamente
    final idxNum = int.tryParse(lower);
    if (idxNum != null && idxNum >= 0 && idxNum <= 6) {
      return diasEsp[idxNum];
    }

    // Función auxiliar para buscar en una lista de traducciones
    int _indexOfIgnoreCase(List<String> list, String value) {
      return list.indexWhere((d) => d.toLowerCase() == value);
    }

    final idxEsp = _indexOfIgnoreCase(diasEsp, lower);
    if (idxEsp != -1) return diasEsp[idxEsp];

    final idxEng = _indexOfIgnoreCase(diasEng, lower);
    if (idxEng != -1) return diasEsp[idxEng];

    final idxFr = _indexOfIgnoreCase(diasFr, lower);
    if (idxFr != -1) return diasEsp[idxFr];

    final idxPt = _indexOfIgnoreCase(diasPt, lower);
    if (idxPt != -1) return diasEsp[idxPt];

    final idxJa = _indexOfIgnoreCase(diasJa, dia); // not lower for CJK
    if (idxJa != -1) return diasEsp[idxJa];

    final idxDe = _indexOfIgnoreCase(diasDe, lower);
    if (idxDe != -1) return diasEsp[idxDe];

    final idxIt = _indexOfIgnoreCase(diasIt, lower);
    if (idxIt != -1) return diasEsp[idxIt];

    final idxNl = _indexOfIgnoreCase(diasNl, lower);
    if (idxNl != -1) return diasEsp[idxNl];

    // Si no se reconoce, devolver tal cual (compatibilidad hacia adelante)
    return dia;
  }

  /// Versión pública de la normalización para que otras partes del código
  /// puedan convertir nombres localizados a la forma canónica interna.
  static String canonicalDia(String dia) => _toCanonicalDia(dia);

  /// Convertir un nombre de día (localizado o canónico) a su índice 0..6.
  /// Retorna -1 si no es posible convertirlo.
  static int diaToIndex(String dia) {
    final diasEsp = [
      'Lunes',
      'Martes',
      'Miércoles',
      'Jueves',
      'Viernes',
      'Sábado',
      'Domingo',
    ];
    final canon = _toCanonicalDia(dia);
    final idx = diasEsp.indexWhere(
      (d) => d.toLowerCase() == canon.toLowerCase(),
    );
    return idx;
  }

  /// Convertir un índice 0..6 a la representación canónica interna (español).
  /// Si el índice no está en rango, retorna cadena vacía.
  static String indexToCanonicalDia(int index) {
    final diasEsp = [
      'Lunes',
      'Martes',
      'Miércoles',
      'Jueves',
      'Viernes',
      'Sábado',
      'Domingo',
    ];
    if (index < 0 || index > 6) return '';
    return diasEsp[index];
  }

  // Obtener el usuario actual con validación mejorada
  static String? get _currentUserId {
    try {
      final user = _auth.currentUser;
      if (user == null) {
        print('⚠️ HorarioService: Usuario no autenticado');
        return null;
      }
      print('✅ HorarioService: Usuario actual: ${user.uid}');
      return user.uid;
    } catch (e) {
      print('❌ HorarioService: Error al obtener usuario actual: $e');
      return null;
    }
  }

  /// Validar que el usuario esté autenticado
  static void _validateUser() {
    if (_currentUserId == null) {
      throw Exception('Usuario no autenticado. Por favor, inicia sesión.');
    }
  }

  /// Crear un nuevo horario
  static Future<String> crearHorario({
    required TipoHorario tipoHorario,
    required String nombre,
    List<String>? horasPersonalizadas,
  }) async {
    print('🆕 HorarioService: Creando horario $nombre ($tipoHorario)');

    _validateUser();

    try {
      // Desactivar otros horarios activos
      await _desactivarHorariosActivos();

      // Determinar las horas según el tipo de horario
      List<String> horas;

      if (tipoHorario == TipoHorario.personalizado) {
        if (horasPersonalizadas == null || horasPersonalizadas.isEmpty) {
          throw Exception(
            'Se requieren horas personalizadas para horario personalizado',
          );
        }
        horas = horasPersonalizadas;
      } else {
        // Horas predefinidas según el tipo
        horas = _obtenerHorasPredefinidas(tipoHorario);
      }

      print('📊 Generando slots con ${horas.length} horas');

      // Generar slots vacíos para todos los días y horas
      final slots = <SlotHorario>[];
      final diasSemana = [
        'Lunes',
        'Martes',
        'Miércoles',
        'Jueves',
        'Viernes',
        'Sábado',
        'Domingo',
      ];

      for (final dia in diasSemana) {
        for (final hora in horas) {
          slots.add(
            SlotHorario(
              dia: dia,
              hora: hora,
              materiaId: null, // Sin materia asignada inicialmente
              fechaActualizacion: DateTime.now(),
            ),
          );
        }
      }

      print('✅ ${slots.length} slots generados');

      final horario = HorarioCompleto(
        id: '', // Se asignará automáticamente
        userId: _currentUserId!,
        tipoHorario: tipoHorario,
        nombre: nombre,
        materias: {},
        slots: slots,
        fechaCreacion: DateTime.now(),
        fechaActualizacion: DateTime.now(),
        esActivo: true,
        horasPersonalizadas: tipoHorario == TipoHorario.personalizado
            ? horasPersonalizadas
            : null,
      );

      print('📝 Guardando horario en Firestore...');
      final docRef = await _horariosCollection.add(horario.toJson());

      // Actualizar con el ID generado
      await docRef.update({'id': docRef.id});

      print('✅ Horario creado con ID: ${docRef.id}');
      return docRef.id;
    } catch (e, stackTrace) {
      print('❌ Error al crear horario: $e');
      print('📍 Stack trace: $stackTrace');
      rethrow;
    }
  }

  /// Obtener horas predefinidas según el tipo de horario
  static List<String> _obtenerHorasPredefinidas(TipoHorario tipo) {
    switch (tipo) {
      case TipoHorario.escolar:
        return [
          '8:00 - 8:45',
          '8:45 - 9:30',
          '9:30 - 10:15',
          '10:15 - 11:00',
          '11:00 - 11:45',
          '11:45 - 12:30',
          '12:30 - 13:15',
        ];
      case TipoHorario.colegio:
        return [
          '7:30 - 8:20',
          '8:20 - 9:10',
          '9:10 - 10:00',
          '10:00 - 10:50',
          '10:50 - 11:40',
          '11:40 - 12:30',
          '12:30 - 13:20',
          '13:20 - 14:10',
        ];
      case TipoHorario.universidad:
        return [
          '7:00 - 8:40',
          '8:40 - 10:20',
          '10:20 - 12:00',
          '12:00 - 13:40',
          '13:40 - 15:20',
          '15:20 - 17:00',
          '17:00 - 18:40',
        ];
      case TipoHorario.personalizado:
        return []; // Se deben proporcionar horas personalizadas
    }
  }

  /// Obtener el horario activo del usuario
  static Future<HorarioCompleto?> obtenerHorarioActivo() async {
    print('🔍 HorarioService: Buscando horario activo...');

    if (_currentUserId == null) {
      print('⚠️ Usuario no autenticado, retornando null');
      return null;
    }

    try {
      print('📡 Consultando Firestore...');
      final querySnapshot = await _horariosCollection
          .where('userId', isEqualTo: _currentUserId)
          .where('esActivo', isEqualTo: true)
          .limit(1)
          .get();

      if (querySnapshot.docs.isEmpty) {
        print('ℹ️ No se encontró horario activo');
        return null;
      }

      var horario = HorarioCompleto.fromJson(
        querySnapshot.docs.first.data() as Map<String, dynamic>,
      );

      // Normalizar días en los slots cargados
      horario = horario.copyWith(
        slots: horario.slots
            .map(
              (s) => SlotHorario(
                dia: canonicalDia(s.dia),
                hora: s.hora,
                materiaId: s.materiaId,
                fechaActualizacion: s.fechaActualizacion,
              ),
            )
            .toList(),
      );

      print('✅ Horario activo encontrado: ${horario.id} - ${horario.nombre}');
      print(
        '📊 Materias: ${horario.materias.length}, Slots: ${horario.slots.length}',
      );

      return horario;
    } catch (e, stackTrace) {
      print('❌ Error al obtener horario activo: $e');
      print('📍 Stack trace: $stackTrace');
      rethrow;
    }
  }

  /// Obtener todos los horarios del usuario
  static Future<List<HorarioCompleto>> obtenerTodosLosHorarios() async {
    print('🔍 HorarioService: Obteniendo todos los horarios...');

    if (_currentUserId == null) {
      print('⚠️ Usuario no autenticado, retornando lista vacía');
      return [];
    }

    try {
      final querySnapshot = await _horariosCollection
          .where('userId', isEqualTo: _currentUserId)
          .orderBy('fechaActualizacion', descending: true)
          .get();

      final horarios = querySnapshot.docs.map((doc) {
        var h = HorarioCompleto.fromJson(doc.data() as Map<String, dynamic>);
        h = h.copyWith(
          slots: h.slots
              .map(
                (s) => SlotHorario(
                  dia: canonicalDia(s.dia),
                  hora: s.hora,
                  materiaId: s.materiaId,
                  fechaActualizacion: s.fechaActualizacion,
                ),
              )
              .toList(),
        );
        return h;
      }).toList();

      print('✅ Horarios obtenidos: ${horarios.length}');
      return horarios;
    } catch (e, stackTrace) {
      print('❌ Error al obtener horarios: $e');
      print('📍 Stack trace: $stackTrace');
      rethrow;
    }
  }

  /// Agregar una materia al horario
  static Future<void> agregarMateria({
    required String horarioId,
    required Materia materia,
    required String dia,
    required String hora,
  }) async {
    print(
      '📚 HorarioService: Agregando materia ${materia.nombre} a $dia $hora',
    );
    _validateUser();

    try {
      final horarioRef = _horariosCollection.doc(horarioId);

      await _firestore.runTransaction((transaction) async {
        final horarioSnapshot = await transaction.get(horarioRef);

        if (!horarioSnapshot.exists) {
          throw Exception('Horario no encontrado: $horarioId');
        }

        final horarioData = horarioSnapshot.data() as Map<String, dynamic>;
        final horario = HorarioCompleto.fromJson(horarioData);

        print('📝 Procesando horario: ${horario.nombre}');

        // Agregar la materia
        final nuevasMaterias = Map<String, Materia>.from(horario.materias);
        nuevasMaterias[materia.id] = materia;

        // Normalizar día para almacenamiento (evita problemas con idiomas)
        final canonicalDia = _toCanonicalDia(dia);

        // Agregar o actualizar el slot
        final nuevosSlots = List<SlotHorario>.from(horario.slots);

        // Remover slot existente si existe (comparación con forma canónica)
        nuevosSlots.removeWhere((s) => s.dia == canonicalDia && s.hora == hora);

        // Agregar nuevo slot con día canónico
        nuevosSlots.add(
          SlotHorario(
            dia: canonicalDia,
            hora: hora,
            materiaId: materia.id,
            fechaActualizacion: DateTime.now(),
          ),
        );

        final horarioActualizado = horario.copyWith(
          materias: nuevasMaterias,
          slots: nuevosSlots,
          fechaActualizacion: DateTime.now(),
        );

        transaction.update(horarioRef, horarioActualizado.toJson());
        print('✅ Materia agregada exitosamente');
      });
    } catch (e, stackTrace) {
      print('❌ Error al agregar materia: $e');
      print('📍 Stack trace: $stackTrace');
      rethrow;
    }
  }

  /// Remover una materia del horario
  static Future<void> removerMateria({
    required String horarioId,
    required String dia,
    required String hora,
  }) async {
    print('🗑️ HorarioService: Removiendo materia de $dia $hora');
    _validateUser();

    try {
      final horarioRef = _horariosCollection.doc(horarioId);

      await _firestore.runTransaction((transaction) async {
        final horarioSnapshot = await transaction.get(horarioRef);

        if (!horarioSnapshot.exists) {
          throw Exception('Horario no encontrado: $horarioId');
        }

        final horarioData = horarioSnapshot.data() as Map<String, dynamic>;
        final horario = HorarioCompleto.fromJson(horarioData);

        // Usar día canónico para buscar/remover
        final canonicalDia = _toCanonicalDia(dia);

        // Encontrar el slot a remover
        final slotARemover = horario.slots.firstWhere(
          (s) => s.dia == canonicalDia && s.hora == hora,
          orElse: () => SlotHorario(dia: canonicalDia, hora: hora),
        );

        // Remover slot
        final nuevosSlots = List<SlotHorario>.from(horario.slots);
        nuevosSlots.removeWhere((s) => s.dia == canonicalDia && s.hora == hora);

        // Remover materia si ya no se usa
        final nuevasMaterias = Map<String, Materia>.from(horario.materias);
        if (slotARemover.materiaId != null) {
          final materiaEnUso = nuevosSlots.any(
            (s) => s.materiaId == slotARemover.materiaId,
          );
          if (!materiaEnUso) {
            nuevasMaterias.remove(slotARemover.materiaId);
            print(
              '🗑️ Materia ${slotARemover.materiaId} removida completamente',
            );
          }
        }

        final horarioActualizado = horario.copyWith(
          materias: nuevasMaterias,
          slots: nuevosSlots,
          fechaActualizacion: DateTime.now(),
        );

        transaction.update(horarioRef, horarioActualizado.toJson());
        print('✅ Materia removida exitosamente');
      });
    } catch (e, stackTrace) {
      print('❌ Error al remover materia: $e');
      print('📍 Stack trace: $stackTrace');
      rethrow;
    }
  }

  /// Cambiar tipo de horario (limpia todo el horario actual)
  static Future<void> cambiarTipoHorario({
    required String horarioId,
    required TipoHorario nuevoTipo,
  }) async {
    print('🔄 HorarioService: Cambiando tipo de horario a $nuevoTipo');
    _validateUser();

    try {
      final horarioRef = _horariosCollection.doc(horarioId);

      await horarioRef.update({
        'tipoHorario': nuevoTipo.toString(),
        'materias': {},
        'slots': [],
        'fechaActualizacion': DateTime.now().toIso8601String(),
      });

      print('✅ Tipo de horario cambiado exitosamente');
    } catch (e, stackTrace) {
      print('❌ Error al cambiar tipo de horario: $e');
      print('📍 Stack trace: $stackTrace');
      rethrow;
    }
  }

  /// Limpiar todo el horario
  static Future<void> limpiarHorario(String horarioId) async {
    print('🧹 HorarioService: Limpiando horario $horarioId');
    _validateUser();

    try {
      final horarioRef = _horariosCollection.doc(horarioId);

      await horarioRef.update({
        'materias': {},
        'slots': [],
        'fechaActualizacion': DateTime.now().toIso8601String(),
      });

      print('✅ Horario limpiado exitosamente');
    } catch (e, stackTrace) {
      print('❌ Error al limpiar horario: $e');
      print('📍 Stack trace: $stackTrace');
      rethrow;
    }
  }

  /// Actualizar las horas de un horario
  static Future<void> actualizarHorasHorario({
    required String horarioId,
    required List<String> nuevasHoras,
  }) async {
    print('🕐 HorarioService: Actualizando horas del horario $horarioId');
    _validateUser();

    try {
      final horarioRef = _horariosCollection.doc(horarioId);

      await _firestore.runTransaction((transaction) async {
        final horarioSnapshot = await transaction.get(horarioRef);

        if (!horarioSnapshot.exists) {
          throw Exception('Horario no encontrado: $horarioId');
        }

        final horarioData = horarioSnapshot.data() as Map<String, dynamic>;
        final horario = HorarioCompleto.fromJson(horarioData);

        print('📝 Procesando horario: ${horario.nombre}');
        print(
          '📊 Horas actuales: ${horario.slots.map((s) => s.hora).toSet().toList()}',
        );
        print('📊 Nuevas horas: $nuevasHoras');

        // Crear nuevos slots basados en las nuevas horas
        final nuevosSlots = <SlotHorario>[];
        final diasSemana = [
          'Lunes',
          'Martes',
          'Miércoles',
          'Jueves',
          'Viernes',
          'Sábado',
          'Domingo',
        ];

        // Para cada día y cada nueva hora, crear o preservar el slot
        for (final dia in diasSemana) {
          for (final hora in nuevasHoras) {
            // Buscar si existe un slot con este día y hora
            final slotExistente = horario.slots.firstWhere(
              (s) => s.dia == dia && s.hora == hora,
              orElse: () => SlotHorario(dia: dia, hora: hora),
            );

            // Agregar el slot (preservando la materia si existe)
            nuevosSlots.add(
              SlotHorario(
                dia: dia,
                hora: hora,
                materiaId: slotExistente.materiaId,
                fechaActualizacion: DateTime.now(),
              ),
            );
          }
        }

        final horarioActualizado = horario.copyWith(
          slots: nuevosSlots,
          fechaActualizacion: DateTime.now(),
          horasPersonalizadas: nuevasHoras,
          tipoHorario: TipoHorario.personalizado,
        );

        transaction.update(horarioRef, horarioActualizado.toJson());
        print('✅ Horas actualizadas exitosamente');
        print('📊 Total de slots: ${nuevosSlots.length}');
      });
    } catch (e, stackTrace) {
      print('❌ Error al actualizar horas: $e');
      print('📍 Stack trace: $stackTrace');
      rethrow;
    }
  }

  /// Actualizar el nombre de un horario
  static Future<void> actualizarNombreHorario({
    required String horarioId,
    required String nuevoNombre,
  }) async {
    print('✏️ HorarioService: Actualizando nombre del horario $horarioId');
    _validateUser();

    try {
      final horarioRef = _horariosCollection.doc(horarioId);

      await horarioRef.update({
        'nombre': nuevoNombre,
        'fechaActualizacion': DateTime.now().toIso8601String(),
      });

      print('✅ Nombre actualizado exitosamente');
    } catch (e, stackTrace) {
      print('❌ Error al actualizar nombre: $e');
      print('📍 Stack trace: $stackTrace');
      rethrow;
    }
  }

  /// Activar un horario específico
  static Future<void> activarHorario(String horarioId) async {
    print('🔄 HorarioService: Activando horario $horarioId');
    _validateUser();

    try {
      await _desactivarHorariosActivos();

      final horarioRef = _horariosCollection.doc(horarioId);
      await horarioRef.update({
        'esActivo': true,
        'fechaActualizacion': DateTime.now().toIso8601String(),
      });

      print('✅ Horario activado exitosamente');
    } catch (e, stackTrace) {
      print('❌ Error al activar horario: $e');
      print('📍 Stack trace: $stackTrace');
      rethrow;
    }
  }

  /// Eliminar un horario
  static Future<void> eliminarHorario(String horarioId) async {
    print('🗑️ HorarioService: Eliminando horario $horarioId');
    _validateUser();

    try {
      await _horariosCollection.doc(horarioId).delete();
      print('✅ Horario eliminado exitosamente');
    } catch (e, stackTrace) {
      print('❌ Error al eliminar horario: $e');
      print('📍 Stack trace: $stackTrace');
      rethrow;
    }
  }

  /// Duplicar un horario existente
  static Future<String> duplicarHorario({
    required String horarioId,
    required String nuevoNombre,
  }) async {
    print('📋 HorarioService: Duplicando horario $horarioId -> $nuevoNombre');
    _validateUser();

    try {
      final horarioSnapshot = await _horariosCollection.doc(horarioId).get();

      if (!horarioSnapshot.exists) {
        throw Exception('Horario no encontrado para duplicar: $horarioId');
      }

      final horarioOriginal = HorarioCompleto.fromJson(
        horarioSnapshot.data() as Map<String, dynamic>,
      );

      // Desactivar otros horarios activos
      await _desactivarHorariosActivos();

      final horarioNuevo = horarioOriginal.copyWith(
        id: '', // Se asignará automáticamente
        nombre: nuevoNombre,
        fechaCreacion: DateTime.now(),
        fechaActualizacion: DateTime.now(),
        esActivo: true,
      );

      final docRef = await _horariosCollection.add(horarioNuevo.toJson());

      // Actualizar con el ID generado
      await docRef.update({'id': docRef.id});

      print('✅ Horario duplicado con ID: ${docRef.id}');
      return docRef.id;
    } catch (e, stackTrace) {
      print('❌ Error al duplicar horario: $e');
      print('📍 Stack trace: $stackTrace');
      rethrow;
    }
  }

  /// Stream para escuchar cambios en el horario activo
  static Stream<HorarioCompleto?> streamHorarioActivo() {
    print('📡 HorarioService: Creando stream de horario activo...');

    if (_currentUserId == null) {
      print('⚠️ Usuario no autenticado para stream');
      return Stream.value(null);
    }

    try {
      return _horariosCollection
          .where('userId', isEqualTo: _currentUserId)
          .where('esActivo', isEqualTo: true)
          .limit(1)
          .snapshots()
          .map((snapshot) {
            if (snapshot.docs.isEmpty) {
              print('📡 Stream: No hay horario activo');
              return null;
            }

            var horario = HorarioCompleto.fromJson(
              snapshot.docs.first.data() as Map<String, dynamic>,
            );

            horario = horario.copyWith(
              slots: horario.slots
                  .map(
                    (s) => SlotHorario(
                      dia: canonicalDia(s.dia),
                      hora: s.hora,
                      materiaId: s.materiaId,
                      fechaActualizacion: s.fechaActualizacion,
                    ),
                  )
                  .toList(),
            );

            print('📡 Stream: Horario activo actualizado: ${horario.id}');
            return horario;
          })
          .handleError((error, stackTrace) {
            print('❌ Error en stream de horario: $error');
            print('📍 Stack trace: $stackTrace');
          });
    } catch (e, stackTrace) {
      print('❌ Error al crear stream: $e');
      print('📍 Stack trace: $stackTrace');
      return Stream.value(null);
    }
  }

  /// Método privado para desactivar horarios activos
  static Future<void> _desactivarHorariosActivos() async {
    if (_currentUserId == null) {
      print('⚠️ No se pueden desactivar horarios: usuario no autenticado');
      return;
    }

    try {
      print('🔄 Desactivando horarios activos...');

      final querySnapshot = await _horariosCollection
          .where('userId', isEqualTo: _currentUserId)
          .where('esActivo', isEqualTo: true)
          .get();

      if (querySnapshot.docs.isEmpty) {
        print('ℹ️ No hay horarios activos para desactivar');
        return;
      }

      final batch = _firestore.batch();

      for (final doc in querySnapshot.docs) {
        batch.update(doc.reference, {
          'esActivo': false,
          'fechaActualizacion': DateTime.now().toIso8601String(),
        });
      }

      await batch.commit();
      print('✅ ${querySnapshot.docs.length} horarios desactivados');
    } catch (e, stackTrace) {
      print('❌ Error al desactivar horarios activos: $e');
      print('📍 Stack trace: $stackTrace');
      rethrow;
    }
  }

  /// Obtener estadísticas del horario
  static Future<Map<String, dynamic>> obtenerEstadisticas(
    String horarioId,
  ) async {
    print('📊 HorarioService: Obteniendo estadísticas de $horarioId');
    _validateUser();

    try {
      final horarioSnapshot = await _horariosCollection.doc(horarioId).get();

      if (!horarioSnapshot.exists) {
        throw Exception('Horario no encontrado para estadísticas: $horarioId');
      }

      final horario = HorarioCompleto.fromJson(
        horarioSnapshot.data() as Map<String, dynamic>,
      );

      final totalSlots = horario.slots.length;
      final slotsOcupados = horario.slots
          .where((s) => s.materiaId != null)
          .length;
      final totalMaterias = horario.materias.length;

      final estadisticas = {
        'totalSlots': totalSlots,
        'slotsOcupados': slotsOcupados,
        'slotsVacios': totalSlots - slotsOcupados,
        'totalMaterias': totalMaterias,
        'porcentajeCompletado': totalSlots > 0
            ? (slotsOcupados / totalSlots * 100).round()
            : 0,
      };

      print('📊 Estadísticas calculadas: $estadisticas');
      return estadisticas;
    } catch (e, stackTrace) {
      print('❌ Error al obtener estadísticas: $e');
      print('📍 Stack trace: $stackTrace');
      rethrow;
    }
  }
}
