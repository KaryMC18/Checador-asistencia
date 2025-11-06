
import 'package:flutter/material.dart';
import '../data/materia_dao.dart';
import '../model/materia.dart';

class MateriaListPage extends StatefulWidget {
  const MateriaListPage({super.key});
  @override
  State<MateriaListPage> createState() => _MateriaListPageState();
}

class _MateriaListPageState extends State<MateriaListPage> {
  final dao = MateriaDao();
  final ctrlBuscar = TextEditingController();
  late Future<List<Materia>> future;

  @override
  void initState() {
    super.initState();
    future = dao.getAll();
  }

  Future<void> _refresh() async {
    setState(()=>future = dao.getAll(ctrlBuscar.text.trim()));
  }

  void _form([Materia? e]) {
    final nmat = TextEditingController(text: e?.nmat);
    final desc = TextEditingController(text: e?.descripcion);
    showModalBottomSheet(context: context, isScrollControlled: true, builder: (_) {
      return Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(e==null? 'Nueva materia':'Editar materia', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            TextField(controller: nmat, decoration: const InputDecoration(labelText: 'NMAT')),
            TextField(controller: desc, decoration: const InputDecoration(labelText: 'Descripción')),
            const SizedBox(height: 12),
            ElevatedButton(onPressed: () async {
              final m = Materia(nmat: nmat.text.trim(), descripcion: desc.text.trim());
              if (e==null) { await dao.insert(m); } else { await dao.update(m); }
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
      Padding(padding: const EdgeInsets.all(12), child: TextField(
        controller: ctrlBuscar, onChanged: (v)=>_refresh(),
        decoration: InputDecoration(prefixIcon: const Icon(Icons.search), hintText: 'Buscar materia', border: OutlineInputBorder(borderRadius: BorderRadius.circular(14))),
      )),
      Expanded(child: RefreshIndicator(onRefresh: _refresh, child: FutureBuilder(
        future: future,
        builder: (context, snap) {
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());
          final data = snap.data as List<Materia>;
          if (data.isEmpty) return const Center(child: Text('Sin materias'));
          return ListView.separated(
            itemCount: data.length, separatorBuilder: (_, __)=>const Divider(height: 0),
            itemBuilder: (context,i){
              final m = data[i];
              return Dismissible(
                key: ValueKey(m.nmat),
                background: Container(color: Colors.red, alignment: Alignment.centerLeft, padding: const EdgeInsets.only(left:16), child: const Icon(Icons.delete,color: Colors.white)),
                secondaryBackground: Container(color: Colors.blue, alignment: Alignment.centerRight, padding: const EdgeInsets.only(right:16), child: const Icon(Icons.edit,color: Colors.white)),
                confirmDismiss: (dir) async {
                  if (dir==DismissDirection.startToEnd) { await dao.delete(m.nmat); _refresh(); }
                  else { _form(m); }
                  return false;
                },
                child: ListTile(title: Text(m.descripcion), subtitle: Text(m.nmat), onTap: ()=>_form(m)),
              );
            });
        },
      ))),
      Padding(padding: const EdgeInsets.all(16), child: FloatingActionButton.extended(onPressed: ()=>_form(), label: const Text('Agregar'), icon: const Icon(Icons.add)))
    ]);
  }
}
