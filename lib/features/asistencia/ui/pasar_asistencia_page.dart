
import 'package:flutter/material.dart';
import '../data/asistencia_dao.dart';
import '../../consultas/data/reportes_repo.dart';

class PasarAsistenciaPage extends StatefulWidget {
  const PasarAsistenciaPage({super.key});
  @override
  State<PasarAsistenciaPage> createState() => _PasarAsistenciaPageState();
}

class _PasarAsistenciaPageState extends State<PasarAsistenciaPage> {
  final repo = ReportesRepo();
  final asistenciaDao = AsistenciaDao();
  late Future<List<Map<String, Object?>>> _future;

  @override
  void initState() {
    super.initState();
    _future = repo.agendaHoy();
  }

  Future<void> _refresh() async {
    setState(() => _future = repo.agendaHoy());
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: _refresh,
      child: FutureBuilder(
        future: _future,
        builder: (context, snap) {
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());
          final rows = snap.data as List<Map<String, Object?>>;
          if (rows.isEmpty) return const Center(child: Text('Sin clases hoy'));
          return ListView.builder(
            itemCount: rows.length,
            itemBuilder: (context, i) {
              final r = rows[i];
              final nh = r['NHORARIO'] as int;
              final nombre = r['Profesor'] as String;
              final materia = r['Materia'] as String;
              final hora = r['HORA'] as String;
              final aula = '${r['EDIFICIO']} - ${r['SALON']}';
              final estado = (r['Estado'] as int); // -1 sin pasar, 0 ausente, 1 presente
              bool checked = estado == 1;

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: ListTile(
                  title: Text('$nombre • $hora'),
                  subtitle: Text('$materia  |  $aula'),
                  trailing: Switch(
                    value: checked,
                    onChanged: (v) async {
                      await asistenciaDao.marcar(nh, DateTime.now(), v);
                      setState(() => checked = v);
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Asistencia de $nombre: ${v ? 'Presente' : 'Ausente'}'))
                      );
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
