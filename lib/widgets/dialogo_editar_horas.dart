import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';
import '../providers/horario_provider.dart';
import '../models/horario.dart';
import '../utils/horario_utils.dart';
import 'dialogo_configurar_horas.dart';

/// Diálogo para editar las horas de un horario
class DialogoEditarHoras extends StatefulWidget {
  const DialogoEditarHoras({super.key});

  @override
  State<DialogoEditarHoras> createState() => _DialogoEditarHorasState();
}

class _DialogoEditarHorasState extends State<DialogoEditarHoras> {
  bool _isLoading = false;

  Future<void> _editarHoras() async {
    final horarioProvider = context.read<HorarioProvider>();
    final horario = horarioProvider.horarioActivo;

    if (horario == null) {
      Navigator.pop(context);
      return;
    }

    // Obtener horas actuales
    List<String> horasActuales;
    if (horario.tipoHorario == TipoHorario.personalizado) {
      horasActuales = horario.horasPersonalizadas ?? [];
    } else {
      horasActuales = HorarioUtils.obtenerHorasPredefinidas(
        horario.tipoHorario,
      );
    }

    // Si es plantilla, mostrar advertencia
    if (horario.tipoHorario != TipoHorario.personalizado) {
      final confirmar = await showDialog<bool>(
        context: context,
        builder: (context) {
          final themeProvider = context.watch<ThemeProvider>();
          return AlertDialog(
            backgroundColor: themeProvider.dialogBackgroundColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            title: Row(
              children: [
                const Icon(
                  Icons.warning_amber_rounded,
                  color: Colors.orange,
                  size: 28,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Convertir a Personalizado',
                    style: TextStyle(
                      color: themeProvider.dialogTextColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            content: Text(
              'Al editar las horas, este horario se convertirá en tipo "Personalizado" y ya no seguirá la plantilla "${horario.tipoHorario.name}".\n\n¿Deseas continuar?',
              style: TextStyle(color: themeProvider.dialogTextColor),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: Text(
                  'Cancelar',
                  style: TextStyle(
                    color: themeProvider.dialogSecondaryTextColor,
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(context, true),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'Continuar',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          );
        },
      );

      if (confirmar != true || !mounted) {
        Navigator.pop(context, false);
        return;
      }
    }

    // Mostrar diálogo de configuración de horas
    final nuevasHoras = await showDialog<List<String>>(
      context: context,
      builder: (context) =>
          DialogoConfigurarHoras(horasIniciales: horasActuales),
    );

    if (nuevasHoras == null || !mounted) {
      Navigator.pop(context, false);
      return;
    }

    // Actualizar horas
    setState(() {
      _isLoading = true;
    });

    final success = await horarioProvider.actualizarHorasHorario(
      nuevasHoras: nuevasHoras,
    );

    if (mounted) {
      setState(() {
        _isLoading = false;
      });

      Navigator.pop(context, success);

      final messenger = ScaffoldMessenger.of(context);
      if (success) {
        messenger.showSnackBar(
          const SnackBar(
            content: Text('Horas actualizadas exitosamente'),
            backgroundColor: Colors.green,
          ),
        );
      } else {
        messenger.showSnackBar(
          SnackBar(
            content: Text(
              'Error: ${horarioProvider.error ?? 'Error desconocido'}',
            ),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  void initState() {
    super.initState();
    // Iniciar el proceso de edición automáticamente
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _editarHoras();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return AlertDialog(
          backgroundColor: themeProvider.dialogBackgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          content: _isLoading
              ? Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const CircularProgressIndicator(),
                    const SizedBox(height: 16),
                    Text(
                      'Actualizando horas...',
                      style: TextStyle(color: themeProvider.dialogTextColor),
                    ),
                  ],
                )
              : const SizedBox.shrink(),
        );
      },
    );
  }
}
