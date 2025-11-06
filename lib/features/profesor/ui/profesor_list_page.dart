
import 'package:flutter/material.dart';
import '../data/profesor_dao.dart';
import '../model/profesor.dart';

class ProfesorListPage extends StatefulWidget {
  const ProfesorListPage({super.key});

  @override
  State<ProfesorListPage> createState() => _ProfesorListPageState();
}

class _ProfesorListPageState extends State<ProfesorListPage> {
  final dao = ProfesorDao();
  final ctrlBuscar = TextEditingController();
  late Future<List<Profesor>> future;

  @override
  void initState() {
    super.initState();
    future = dao.getAll();
  }

  Future<void> _refresh() async {
    setState(() => future = dao.getAll(ctrlBuscar.text.trim()));
  }

  void _openForm([Profesor? edit]) {
    final nprofCtrl = TextEditingController(text: edit?.nprofesor);
    final nomCtrl = TextEditingController(text: edit?.nombre);
    final carCtrl = TextEditingController(text: edit?.carrera);
    showModalBottomSheet(context: context, isScrollControlled: true, builder: (_) {
      return Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(edit==null? 'Nuevo profesor':'Editar profesor', style: const TextStyle(fontSize: 18,fontWeight: FontWeight.bold)),
            TextField(controller: nprofCtrl, decoration: const InputDecoration(labelText: 'NPROFESOR')),
            TextField(controller: nomCtrl, decoration: const InputDecoration(labelText: 'Nombre')),
            TextField(controller: carCtrl, decoration: const InputDecoration(labelText: 'Carrera')),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () async {
                final p = Profesor(nprofesor: nprofCtrl.text.trim(), nombre: nomCtrl.text.trim(), carrera: carCtrl.text.trim());
                if (edit==null) { await dao.insert(p); } else { await dao.update(p); }
                if (context.mounted) Navigator.pop(context);
                _refresh();
              },
              child: const Text('Guardar'),
            )
          ]),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: TextField(
            controller: ctrlBuscar,
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.search),
              hintText: 'Buscar por nombre',
              suffixIcon: IconButton(icon: const Icon(Icons.close), onPressed: () { ctrlBuscar.clear(); _refresh(); }),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
            ),
            onChanged: (v)=>_refresh(),
          ),
        ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: _refresh,
            child: FutureBuilder(
              future: future,
              builder: (context, snap) {
                if (!snap.hasData) return const Center(child: CircularProgressIndicator());
                final data = snap.data as List<Profesor>;
                if (data.isEmpty) return const Center(child: Text('Sin profesores'));
                return ListView.separated(
                  itemCount: data.length,
                  separatorBuilder: (_, __)=>const Divider(height: 0),
                  itemBuilder: (context, i) {
                    final p = data[i];
                    return Dismissible(
                      key: ValueKey(p.nprofesor),
                      background: Container(color: Colors.red, alignment: Alignment.centerLeft, padding: const EdgeInsets.only(left:16), child: const Icon(Icons.delete,color: Colors.white)),
                      secondaryBackground: Container(color: Colors.blue, alignment: Alignment.centerRight, padding: const EdgeInsets.only(right:16), child: const Icon(Icons.edit,color: Colors.white)),
                      confirmDismiss: (dir) async {
                        if (dir==DismissDirection.startToEnd) {
                          await dao.delete(p.nprofesor);
                          _refresh();
                        } else {
                          _openForm(p);
                        }
                        return false;
                      },
                      child: ListTile(
                        leading: CircleAvatar(child: Text(p.nombre.isNotEmpty? p.nombre[0].toUpperCase():'P')),
                        title: Text(p.nombre),
                        subtitle: Text('${p.nprofesor} • ${p.carrera}'),
                        onTap: ()=>_openForm(p),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: FloatingActionButton.extended(onPressed: ()=>_openForm(), label: const Text('Agregar'), icon: const Icon(Icons.add)),
        )
      ],
    );
  }
}
