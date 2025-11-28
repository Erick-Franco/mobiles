// lib/utils/horario_utils.dart
import 'package:flutter/material.dart';
import '../models/horario.dart';

class HorarioUtils {
  /// Obtener horas predefinidas para un tipo de horario
  static List<String> obtenerHorasPredefinidas(TipoHorario tipo) {
    switch (tipo) {
      case TipoHorario.escolar:
        return [
          '7:40 - 8:25',
          '8:25 - 9:10',
          '9:10 - 9:30',
          '9:30 - 10:15',
          '10:15 - 11:05',
          '11:05 - 11:20',
          '11:20 - 12:05',
          '12:05 - 12:45',
          '12:45 - 13:00',
          '13:00 - 13:45',
          '13:45 - 14:30',
        ];

      case TipoHorario.colegio:
        return [
          '7:40 - 8:25',
          '8:25 - 9:10',
          '9:10 - 9:30',
          '9:30 - 10:15',
          '10:15 - 11:05',
          '11:05 - 11:20',
          '11:20 - 12:05',
          '12:05 - 12:45',
          '12:45 - 13:00',
          '13:00 - 13:45',
          '13:45 - 14:30',
        ];

      case TipoHorario.universidad:
        return [
          '7:30 - 8:20 (M1)',
          '8:25 - 9:15 (M2)',
          '9:20 - 10:10 (M3)',
          '10:15 - 11:05 (M4)',
          '11:15 - 12:05 (M5)',
          '12:10 - 13:00 (M6)',
          '13:10 - 14:00 (T1)',
          '14:05 - 14:55 (T2)',
          '15:00 - 15:50 (T3)',
          '16:00 - 16:50 (T4)',
          '16:55 - 17:45 (T5)',
          '17:50 - 18:40 (T6)',
          '18:45 - 19:35 (N1)',
          '19:40 - 20:30 (N2)',
          '20:35 - 21:25 (N3)',
          '21:30 - 22:20 (N4)',
        ];

      case TipoHorario.personalizado:
        return []; // Horarios personalizados no tienen horas predefinidas
    }
  }

  /// Validar formato de hora "HH:MM - HH:MM" o "HH:MM - HH:MM (Etiqueta)"
  static bool validarFormatoHora(String hora) {
    // Regex para validar formato básico: "HH:MM - HH:MM" o con etiqueta opcional
    final regex = RegExp(r'^\d{1,2}:\d{2}\s*-\s*\d{1,2}:\d{2}(\s*\([^)]+\))?$');
    return regex.hasMatch(hora.trim());
  }

  /// Parsear hora string a TimeOfDay
  /// Ejemplo: "7:40" -> TimeOfDay(hour: 7, minute: 40)
  static TimeOfDay? parsearHora(String hora) {
    try {
      final parts = hora.trim().split(':');
      if (parts.length != 2) return null;

      final hour = int.tryParse(parts[0]);
      final minute = int.tryParse(parts[1]);

      if (hour == null || minute == null) return null;
      if (hour < 0 || hour > 23) return null;
      if (minute < 0 || minute > 59) return null;

      return TimeOfDay(hour: hour, minute: minute);
    } catch (e) {
      return null;
    }
  }

  /// Extraer hora de inicio de un string de rango
  /// Ejemplo: "7:40 - 8:25" -> "7:40"
  static String? extraerHoraInicio(String rangoHora) {
    try {
      // Remover etiquetas opcionales como (M1), (T2), etc.
      final sinEtiqueta = rangoHora.replaceAll(RegExp(r'\s*\([^)]+\)'), '');
      final parts = sinEtiqueta.split('-');
      if (parts.isEmpty) return null;
      return parts[0].trim();
    } catch (e) {
      return null;
    }
  }

  /// Extraer hora de fin de un string de rango
  /// Ejemplo: "7:40 - 8:25" -> "8:25"
  static String? extraerHoraFin(String rangoHora) {
    try {
      // Remover etiquetas opcionales como (M1), (T2), etc.
      final sinEtiqueta = rangoHora.replaceAll(RegExp(r'\s*\([^)]+\)'), '');
      final parts = sinEtiqueta.split('-');
      if (parts.length < 2) return null;
      return parts[1].trim();
    } catch (e) {
      return null;
    }
  }

  /// Formatear TimeOfDay a string "HH:MM"
  static String formatearHora(TimeOfDay time) {
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  /// Crear rango de hora desde dos TimeOfDay
  static String crearRangoHora(
    TimeOfDay inicio,
    TimeOfDay fin, {
    String? etiqueta,
  }) {
    final horaInicio = formatearHora(inicio);
    final horaFin = formatearHora(fin);

    if (etiqueta != null && etiqueta.isNotEmpty) {
      return '$horaInicio - $horaFin ($etiqueta)';
    }
    return '$horaInicio - $horaFin';
  }

  /// Validar que hora fin sea mayor que hora inicio
  static bool validarRangoHora(TimeOfDay inicio, TimeOfDay fin) {
    final minutosInicio = inicio.hour * 60 + inicio.minute;
    final minutosFin = fin.hour * 60 + fin.minute;
    return minutosFin > minutosInicio;
  }
}
