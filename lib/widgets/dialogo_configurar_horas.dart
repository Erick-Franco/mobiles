// lib/widgets/dialogo_configurar_horas.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';
import '../utils/horario_utils.dart';

class DialogoConfigurarHoras extends StatefulWidget {
  final List<String>? horasIniciales;

  const DialogoConfigurarHoras({super.key, this.horasIniciales});

  @override
  State<DialogoConfigurarHoras> createState() => _DialogoConfigurarHorasState();
}

class _DialogoConfigurarHorasState extends State<DialogoConfigurarHoras> {
  final List<_PeriodoHora> _periodos = [];
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    // Si hay horas iniciales, cargarlas
    if (widget.horasIniciales != null && widget.horasIniciales!.isNotEmpty) {
      for (final hora in widget.horasIniciales!) {
        final inicio = HorarioUtils.extraerHoraInicio(hora);
        final fin = HorarioUtils.extraerHoraFin(hora);

        if (inicio != null && fin != null) {
          final timeInicio = HorarioUtils.parsearHora(inicio);
          final timeFin = HorarioUtils.parsearHora(fin);

          if (timeInicio != null && timeFin != null) {
            _periodos.add(_PeriodoHora(inicio: timeInicio, fin: timeFin));
          }
        }
      }
    }

    // Si no hay períodos, agregar uno por defecto
    if (_periodos.isEmpty) {
      _agregarPeriodo();
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _agregarPeriodo() {
    setState(() {
      // Calcular hora de inicio basada en el último período
      TimeOfDay inicio;
      TimeOfDay fin;

      if (_periodos.isEmpty) {
        inicio = const TimeOfDay(hour: 7, minute: 0);
        fin = const TimeOfDay(hour: 8, minute: 0);
      } else {
        final ultimoPeriodo = _periodos.last;
        inicio = ultimoPeriodo.fin;

        // Agregar 1 hora
        int nuevaHora = inicio.hour + 1;
        int nuevoMinuto = inicio.minute;

        if (nuevaHora >= 24) nuevaHora = 23;

        fin = TimeOfDay(hour: nuevaHora, minute: nuevoMinuto);
      }

      _periodos.add(_PeriodoHora(inicio: inicio, fin: fin));
    });

    // Scroll al final después de agregar
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _eliminarPeriodo(int index) {
    if (_periodos.length > 1) {
      setState(() {
        _periodos.removeAt(index);
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Debe haber al menos un período'),
          backgroundColor: Colors.orange,
        ),
      );
    }
  }

  Future<void> _seleccionarHora({
    required int index,
    required bool esInicio,
  }) async {
    final periodo = _periodos[index];
    final horaActual = esInicio ? periodo.inicio : periodo.fin;

    final TimeOfDay? nuevaHora = await showTimePicker(
      context: context,
      initialTime: horaActual,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            timePickerTheme: TimePickerThemeData(
              backgroundColor: Theme.of(context).cardColor,
            ),
          ),
          child: child!,
        );
      },
    );

    if (nuevaHora != null) {
      setState(() {
        if (esInicio) {
          _periodos[index] = _PeriodoHora(inicio: nuevaHora, fin: periodo.fin);
        } else {
          _periodos[index] = _PeriodoHora(
            inicio: periodo.inicio,
            fin: nuevaHora,
          );
        }
      });
    }
  }

  bool _validarPeriodos() {
    for (int i = 0; i < _periodos.length; i++) {
      final periodo = _periodos[i];

      if (!HorarioUtils.validarRangoHora(periodo.inicio, periodo.fin)) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Período ${i + 1}: La hora de fin debe ser mayor que la de inicio',
            ),
            backgroundColor: Colors.red,
          ),
        );
        return false;
      }
    }
    return true;
  }

  void _guardar() {
    if (!_validarPeriodos()) return;

    final horas = _periodos.map((p) {
      return HorarioUtils.crearRangoHora(p.inicio, p.fin);
    }).toList();

    Navigator.pop(context, horas);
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
                child: const Icon(
                  Icons.access_time,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Configurar Horas',
                  style: TextStyle(
                    color: themeProvider.dialogTextColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
            ],
          ),
          content: SizedBox(
            width: double.maxFinite,
            height: 400,
            child: Column(
              children: [
                Text(
                  'Define los períodos de tu horario',
                  style: TextStyle(
                    color: themeProvider.dialogSecondaryTextColor,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: ListView.builder(
                    controller: _scrollController,
                    itemCount: _periodos.length,
                    itemBuilder: (context, index) {
                      final periodo = _periodos[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        color: themeProvider.isDarkMode
                            ? const Color(0xFF2C2C2C)
                            : Colors.grey.shade50,
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            children: [
                              // Número del período
                              Container(
                                width: 32,
                                height: 32,
                                decoration: BoxDecoration(
                                  color: themeProvider.isDarkMode
                                      ? const Color(0xFF6C757D)
                                      : Colors.purpleAccent,
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                  child: Text(
                                    '${index + 1}',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),

                              // Hora inicio
                              Expanded(
                                child: InkWell(
                                  onTap: () => _seleccionarHora(
                                    index: index,
                                    esInicio: true,
                                  ),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 8,
                                    ),
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: themeProvider.dialogBorderColor,
                                      ),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      HorarioUtils.formatearHora(
                                        periodo.inicio,
                                      ),
                                      style: TextStyle(
                                        color: themeProvider.dialogTextColor,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ),
                              ),

                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                ),
                                child: Icon(
                                  Icons.arrow_forward,
                                  color: themeProvider.dialogSecondaryTextColor,
                                  size: 16,
                                ),
                              ),

                              // Hora fin
                              Expanded(
                                child: InkWell(
                                  onTap: () => _seleccionarHora(
                                    index: index,
                                    esInicio: false,
                                  ),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 8,
                                    ),
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: themeProvider.dialogBorderColor,
                                      ),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      HorarioUtils.formatearHora(periodo.fin),
                                      style: TextStyle(
                                        color: themeProvider.dialogTextColor,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ),
                              ),

                              // Botón eliminar
                              IconButton(
                                icon: const Icon(Icons.delete_outline),
                                color: Colors.red,
                                onPressed: () => _eliminarPeriodo(index),
                                tooltip: 'Eliminar período',
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: _agregarPeriodo,
                  icon: const Icon(Icons.add),
                  label: const Text('Agregar Período'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: themeProvider.isDarkMode
                        ? const Color(0xFF6C757D)
                        : Colors.purpleAccent,
                    side: BorderSide(
                      color: themeProvider.isDarkMode
                          ? const Color(0xFF6C757D)
                          : Colors.purpleAccent,
                    ),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                'Cancelar',
                style: TextStyle(color: themeProvider.dialogSecondaryTextColor),
              ),
            ),
            ElevatedButton(
              onPressed: _guardar,
              style: ElevatedButton.styleFrom(
                backgroundColor: themeProvider.isDarkMode
                    ? const Color(0xFF6C757D)
                    : Colors.purpleAccent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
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

class _PeriodoHora {
  final TimeOfDay inicio;
  final TimeOfDay fin;

  _PeriodoHora({required this.inicio, required this.fin});
}
