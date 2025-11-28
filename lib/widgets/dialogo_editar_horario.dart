// lib/widgets/dialogo_editar_horario.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/horario.dart';
import '../providers/theme_provider.dart';
import '../providers/horario_provider.dart';
import 'dialogo_editar_horas.dart';

class DialogoEditarHorario extends StatefulWidget {
  final HorarioCompleto horario;

  const DialogoEditarHorario({super.key, required this.horario});

  @override
  State<DialogoEditarHorario> createState() => _DialogoEditarHorarioState();
}

class _DialogoEditarHorarioState extends State<DialogoEditarHorario> {
  late TextEditingController _nombreController;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _nombreController = TextEditingController(text: widget.horario.nombre);
  }

  @override
  void dispose() {
    _nombreController.dispose();
    super.dispose();
  }

  Future<void> _guardarCambios() async {
    if (_nombreController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Por favor ingresa un nombre para el horario'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Si el nombre no cambió, no hacer nada
    if (_nombreController.text.trim() == widget.horario.nombre) {
      Navigator.pop(context);
      return;
    }

    setState(() {
      _isLoading = true;
    });

    final horarioProvider = context.read<HorarioProvider>();

    // Actualizar el nombre del horario
    final success = await horarioProvider.actualizarNombreHorario(
      horarioId: widget.horario.id,
      nuevoNombre: _nombreController.text.trim(),
    );

    if (mounted) {
      setState(() {
        _isLoading = false;
      });

      if (success) {
        Navigator.pop(context, true);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Horario actualizado exitosamente'),
            backgroundColor: Colors.green,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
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
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return AlertDialog(
          backgroundColor: themeProvider.dialogBackgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: themeProvider.isDarkMode
                        ? [const Color(0xFF6C757D), const Color(0xFF495057)]
                        : [Colors.purpleAccent, Colors.pinkAccent],
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.edit, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 12),
              Text(
                'Editar Horario',
                style: TextStyle(
                  color: themeProvider.dialogTextColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Nombre del horario:',
                style: TextStyle(
                  color: themeProvider.dialogTextColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _nombreController,
                style: TextStyle(color: themeProvider.dialogTextColor),
                decoration: InputDecoration(
                  hintText: 'Ej: Semestre 2024-1',
                  hintStyle: TextStyle(
                    color: themeProvider.dialogSecondaryTextColor,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: themeProvider.dialogBorderColor,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: themeProvider.dialogBorderColor,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                      color: themeProvider.isDarkMode
                          ? const Color(0xFF6C757D)
                          : Colors.purpleAccent,
                      width: 2,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: themeProvider.isDarkMode
                      ? const Color(0xFF2C2C2C)
                      : Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.info_outline,
                          size: 16,
                          color: themeProvider.dialogSecondaryTextColor,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Información del horario',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: themeProvider.dialogTextColor,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Tipo: ${widget.horario.tipoHorario.toString().split('.').last}',
                      style: TextStyle(
                        fontSize: 12,
                        color: themeProvider.dialogSecondaryTextColor,
                      ),
                    ),
                    Text(
                      'Materias: ${widget.horario.materias.length}',
                      style: TextStyle(
                        fontSize: 12,
                        color: themeProvider.dialogSecondaryTextColor,
                      ),
                    ),
                    Text(
                      'Slots: ${widget.horario.slots.length}',
                      style: TextStyle(
                        fontSize: 12,
                        color: themeProvider.dialogSecondaryTextColor,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              OutlinedButton.icon(
                onPressed: () async {
                  // Importar el diálogo de editar horas
                  final result = await showDialog(
                    context: context,
                    builder: (context) => const DialogoEditarHoras(),
                  );

                  // Si se actualizaron las horas, cerrar este diálogo también
                  if (result == true && mounted) {
                    Navigator.pop(context, true);
                  }
                },
                icon: Icon(
                  Icons.access_time,
                  color: themeProvider.isDarkMode
                      ? const Color(0xFF6C757D)
                      : Colors.purpleAccent,
                ),
                label: Text(
                  'Editar Horas del Horario',
                  style: TextStyle(
                    color: themeProvider.isDarkMode
                        ? const Color(0xFF6C757D)
                        : Colors.purpleAccent,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(
                    color: themeProvider.isDarkMode
                        ? const Color(0xFF6C757D)
                        : Colors.purpleAccent,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: _isLoading ? null : () => Navigator.pop(context),
              child: Text(
                'Cancelar',
                style: TextStyle(color: themeProvider.dialogSecondaryTextColor),
              ),
            ),
            ElevatedButton(
              onPressed: _isLoading ? null : _guardarCambios,
              style: ElevatedButton.styleFrom(
                backgroundColor: themeProvider.isDarkMode
                    ? const Color(0xFF6C757D)
                    : Colors.purpleAccent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: _isLoading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                  : const Text(
                      'Guardar',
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
  }
}
