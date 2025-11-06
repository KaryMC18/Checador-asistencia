
import 'package:flutter/material.dart';
import 'features/profesor/ui/profesor_list_page.dart';
import 'features/materia/ui/materia_list_page.dart';
import 'features/horario/ui/horario_list_page.dart';
import 'features/asistencia/ui/pasar_asistencia_page.dart';
import 'features/consultas/ui/consultas_page.dart';
import 'core/db/app_database.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Inicializa DB
  await AppDatabase().database;
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Asistencias',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int idx = 2;
  final pages = const [
    ProfesorListPage(),
    MateriaListPage(),
    HorarioListPage(),
    PasarAsistenciaPage(),
    ConsultasPage(),
  ];
  final titles = const ['Profesores','Materias','Horarios','Asistencia','Consultas'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(titles[idx])),
      body: pages[idx],
      bottomNavigationBar: NavigationBar(
        selectedIndex: idx,
        onDestinationSelected: (i)=>setState(()=>idx=i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.person), label: 'Profesores'),
          NavigationDestination(icon: Icon(Icons.book_outlined), label: 'Materias'),
          NavigationDestination(icon: Icon(Icons.schedule), label: 'Horarios'),
          NavigationDestination(icon: Icon(Icons.check_circle), label: 'Asistencia'),
          NavigationDestination(icon: Icon(Icons.query_stats), label: 'Consultas'),
        ],
      ),
    );
  }
}
