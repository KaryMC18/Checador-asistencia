
import 'package:flutter/material.dart';
import 'data/reportes_repo.dart';

class ConsultasPage extends StatefulWidget {
  const ConsultasPage({super.key});
  @override
  State<ConsultasPage> createState() => _ConsultasPageState();
}

class _ConsultasPageState extends State<ConsultasPage> {
  final repo = ReportesRepo();
  final fechaCtrl = TextEditingController(text: DateTime.now().toIso8601String().substring(0,10));

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        Card(
          child: ListTile(
            title: const Text('Profesores con clase a las 08:00 en UD'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () async {
              final rows = await repo.profesores8amUD();
              _showResults('8:00 en UD', rows);
            },
          ),
        ),
        Card(
          child: ListTile(
            title: const Text('Asistieron en fecha específica'),
            subtitle: Row(children: [
              Expanded(child: TextField(controller: fechaCtrl, decoration: const InputDecoration(labelText: 'YYYY-MM-DD'))),
            ]),
            trailing: IconButton(icon: const Icon(Icons.search), onPressed: () async {
              final rows = await repo.asistentesPorFecha(fechaCtrl.text.trim());
              _showResults('Asistieron ${fechaCtrl.text}', rows);
            }),
          ),
        ),
        Card(
          child: ListTile(
            title: const Text('Agenda de hoy (con estado)'),
            onTap: () async {
              final rows = await repo.agendaHoy();
              _showResults('Agenda de hoy', rows);
            },
          ),
        ),
      ],
    );
  }

  void _showResults(String titulo, List<Map<String, Object?>> rows) {
    showModalBottomSheet(context: context, builder: (_) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(titulo, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 8),
            if (rows.isEmpty) const Text('Sin resultados'),
            if (rows.isNotEmpty) SizedBox(
              height: 300,
              child: ListView.separated(
                itemCount: rows.length,
                separatorBuilder: (_, __)=>const Divider(height: 0),
                itemBuilder: (_, i)=> ListTile(title: Text(rows[i].values.join(' | '))),
              ),
            )
          ]),
        ),
      );
    });
  }
}
