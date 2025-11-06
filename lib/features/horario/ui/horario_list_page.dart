
import 'package:flutter/material.dart';
import '../data/horario_dao.dart';
import '../model/horario.dart';

class HorarioListPage extends StatefulWidget {
  const HorarioListPage({super.key});
  @override
  State<HorarioListPage> createState() => _HorarioListPageState();
}

class _HorarioListPageState extends State<HorarioListPage> {
  final dao = HorarioDao();
  late Future<List<Horario>> future;

  final nprofCtrl = TextEditingController();
  final nmatCtrl = TextEditingController();
  final horaCtrl = TextEditingController();
  final edificioCtrl = TextEditingController();
  final salonCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    future = dao.getAll();
  }

  Future<void> _refresh() async {
    setState(()=>future = dao.getAll());
  }

  void _form([Horario? h]){
    nprofCtrl.text = h?.nprofesor ?? '';
    nmatCtrl.text = h?.nmat ?? '';
    horaCtrl.text = h?.hora ?? '';
    edificioCtrl.text = h?.edificio ?? '';
    salonCtrl.text = h?.salon ?? '';
    showModalBottomSheet(context: context, isScrollControlled: true, builder: (_){
      return Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(h==null? 'Nuevo horario':'Editar horario', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            TextField(controller: nprofCtrl, decoration: const InputDecoration(labelText: 'NPROFESOR')),
            TextField(controller: nmatCtrl, decoration: const InputDecoration(labelText: 'NMAT')),
            TextField(controller: horaCtrl, decoration: const InputDecoration(labelText: 'Hora (24h, ej. 08:00)')),
            TextField(controller: edificioCtrl, decoration: const InputDecoration(labelText: 'Edificio')),
            TextField(controller: salonCtrl, decoration: const InputDecoration(labelText: 'Salón')),
            const SizedBox(height: 12),
            ElevatedButton(onPressed: () async {
              final nuevo = Horario(
                nhorario: h?.nhorario,
                nprofesor: nprofCtrl.text.trim(),
                nmat: nmatCtrl.text.trim(),
                hora: horaCtrl.text.trim(),
                edificio: edificioCtrl.text.trim(),
                salon: salonCtrl.text.trim(),
              );
              if (h==null) { await dao.insert(nuevo); } else { await dao.update(nuevo); }
              if (context.mounted) Navigator.pop(context);
              _refresh();
            }, child: const Text('Guardar'))
          ]),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Expanded(child: RefreshIndicator(onRefresh: _refresh, child: FutureBuilder(
        future: future,
        builder: (context, snap){
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());
          final data = snap.data as List<Horario>;
          if (data.isEmpty) return const Center(child: Text('Sin horarios'));
          return ListView.separated(
            itemCount: data.length, separatorBuilder: (_, __)=>const Divider(height: 0),
            itemBuilder: (context,i){
              final h = data[i];
              return Dismissible(
                key: ValueKey(h.nhorario),
                background: Container(color: Colors.red, alignment: Alignment.centerLeft, padding: const EdgeInsets.only(left:16), child: const Icon(Icons.delete,color: Colors.white)),
                secondaryBackground: Container(color: Colors.blue, alignment: Alignment.centerRight, padding: const EdgeInsets.only(right:16), child: const Icon(Icons.edit,color: Colors.white)),
                confirmDismiss: (dir) async {
                  if (dir==DismissDirection.startToEnd) { await dao.delete(h.nhorario!); _refresh(); }
                  else { _form(h); }
                  return false;
                },
                child: ListTile(
                  title: Text('${h.hora}  • ${h.edificio}-${h.salon}'),
                  subtitle: Text('Prof: ${h.nprofesor}  |  Mat: ${h.nmat}'),
                  onTap: ()=>_form(h),
                ),
              );
            });
        },
      ))),
      Padding(padding: const EdgeInsets.all(16), child: FloatingActionButton.extended(onPressed: ()=>_form(), label: const Text('Agregar'), icon: const Icon(Icons.add)))
    ]);
  }
}
