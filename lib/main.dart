import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Hoja de Vida",
      debugShowCheckedModeBanner: false,
      home: Base(),
    );
  }
}

class Base extends StatefulWidget {
  const Base({super.key});

  @override
  State<Base> createState() => _BaseState();
}

class _BaseState extends State<Base> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Hoja de Vida"),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          CircleAvatar(
                  radius: 75,
                  backgroundImage: AssetImage("assets/foto.jpg"),
                ),

          // Informacion Personal
          Card(
            color: Colors.cyan,
            child: ListTile(
              title: Text("Información Personal"),
              leading: Icon(Icons.person),
              trailing: Icon(Icons.arrow_forward_ios_outlined),
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  builder: (r) {
                    return Scaffold(
                      appBar: AppBar(
                        title: Text("Información Personal"),
                        backgroundColor: Colors.teal,
                        foregroundColor: Colors.white,
                      ),
                      body: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ListTile(
                              leading: Icon(Icons.badge, color: Colors.teal),
                              title: Text("Nombre Completo"),
                              subtitle: Text(
                                "Cristhian Farley Garces Bonilla",
                                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                              ),
                            ),
                            Divider(),
                            ListTile(
                              leading: Icon(Icons.location_city, color: Colors.teal),
                              title: Text("Ciudad"),
                              subtitle: Text("Cali, Colombia"),
                            ),
                            Divider(),
                            ListTile(
                              leading: Icon(Icons.phone, color: Colors.teal),
                              title: Text("Teléfono"),
                              subtitle: Text("3508329401"),
                            ),
                            Divider(),
                            ListTile(
                              leading: Icon(Icons.email, color: Colors.teal),
                              title: Text("Correo Electrónico"),
                              subtitle: Text("cristhianfarleygarcesbonilla18@gmail.com"),
                            ),
                            Divider(),
                            ListTile(
                              leading: Icon(Icons.school, color: Colors.teal),
                              title: Text("Carrera / Profesión"),
                              subtitle: Text("Ingeniería en Sistemas"),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),

          // Estudios Realizados
          Card(
            color: Colors.blue[200],
            child: ListTile(
              title: Text("Estudios Realizados"),
              leading: Icon(Icons.school),
              trailing: Icon(Icons.arrow_forward_ios_outlined),
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  builder: (r) {
                    return EstudiosScreen();
                  },
                );
              },
            ),
          ),

          // Experiencia Laboral
          Card(
            color: Colors.purple[200],
            child: ListTile(
              title: Text("Experiencia Laboral"),
              leading: Icon(Icons.work),
              trailing: Icon(Icons.arrow_forward_ios_outlined),
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  builder: (r) {
                    return Scaffold(
                      appBar: AppBar(
                        title: Text("Experiencia Laboral"),
                        backgroundColor: Colors.purple,
                        foregroundColor: Colors.white,
                      ),
                      body: ListView.builder(
                        itemCount: experiencias.length,
                        itemBuilder: (BuildContext context, int index) {
                          return Card(
                            margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            child: ListTile(
                              leading: Icon(Icons.work, color: Colors.purple),
                              title: Text(
                                experiencias[index]["puesto"],
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    experiencias[index]["empresa"],
                                    style: TextStyle(fontStyle: FontStyle.italic),
                                  ),
                                  Text(experiencias[index]["descripcion"]),
                                ],
                              ),
                              trailing: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(experiencias[index]["fechaInicio"], style: TextStyle(fontSize: 11)),
                                  Text(experiencias[index]["fechaFin"], style: TextStyle(fontSize: 11)),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ),

          // Referencias
          Card(
            color: Colors.redAccent[100],
            child: ListTile(
              title: Text("Referencias"),
              leading: Icon(Icons.people),
              trailing: Icon(Icons.arrow_forward_ios_outlined),
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  builder: (r) {
                    return Scaffold(
                      appBar: AppBar(
                        title: Text("Referencias"),
                        backgroundColor: Colors.redAccent,
                        foregroundColor: Colors.white,
                      ),
                      body: ListView.builder(
                        itemCount: referencias.length,
                        itemBuilder: (BuildContext context, int index) {
                          return Card(
                            margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            child: ListTile(
                              leading: Icon(Icons.person, color: Colors.redAccent),
                              title: Text(
                                referencias[index]["nombre"],
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("${referencias[index]["cargo"]} - ${referencias[index]["empresa"]}"),
                                  Text("📞 ${referencias[index]["telefono"]}"),
                                  Text("✉️ ${referencias[index]["email"]}"),
                                  Text("🔗 ${referencias[index]["relacion"]}"),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

////////////////////////////////////////////////////////////////////////////////////
// PANTALLA DE ESTUDIOS (StatefulWidget para manejar agregar/eliminar/actualizar)
////////////////////////////////////////////////////////////////////////////////////

class EstudiosScreen extends StatefulWidget {
  const EstudiosScreen({super.key});

  @override
  State<EstudiosScreen> createState() => _EstudiosScreenState();
}

class _EstudiosScreenState extends State<EstudiosScreen> {
  // Controladores para el formulario de agregar/actualizar
  final TextEditingController _tituloController = TextEditingController();
  final TextEditingController _descripcionController = TextEditingController();
  final TextEditingController _fechaController = TextEditingController();

  void _limpiarControladores() {
    _tituloController.clear();
    _descripcionController.clear();
    _fechaController.clear();
  }

  // Abre el formulario para AGREGAR un nuevo estudio
  void _mostrarFormularioAgregar() {
    _limpiarControladores();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (r) {
        return Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: Scaffold(
            appBar: AppBar(
              title: Text("Nuevo Estudio"),
              backgroundColor: Colors.cyanAccent,
              foregroundColor: Colors.black,
            ),
            body: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                children: [
                  TextField(
                    controller: _tituloController,
                    decoration: InputDecoration(
                      labelText: "Título del estudio",
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.title),
                    ),
                  ),
                  SizedBox(height: 12),
                  TextField(
                    controller: _descripcionController,
                    decoration: InputDecoration(
                      labelText: "Descripción",
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.description),
                    ),
                  ),
                  SizedBox(height: 12),
                  TextField(
                    controller: _fechaController,
                    decoration: InputDecoration(
                      labelText: "Fecha (YYYY-MM-DD)",
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.date_range),
                    ),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      minimumSize: Size(double.infinity, 48),
                    ),
                    icon: Icon(Icons.save),
                    label: Text("Guardar"),
                    onPressed: () {
                      if (_tituloController.text.isNotEmpty) {
                        setState(() {
                          estudios.add({
                            'titulo': _tituloController.text,
                            'descripcion': _descripcionController.text,
                            'fecha': _fechaController.text,
                          });
                        });
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Estudio agregado correctamente")),
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // Abre el formulario para ACTUALIZAR un estudio existente
  void _mostrarFormularioActualizar(int index) {
    _tituloController.text = estudios[index]["titulo"];
    _descripcionController.text = estudios[index]["descripcion"];
    _fechaController.text = estudios[index]["fecha"];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (r) {
        return Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: Scaffold(
            appBar: AppBar(
              title: Text("Actualizar Estudio"),
              backgroundColor: Colors.blue[200],
              foregroundColor: Colors.black,
            ),
            body: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                children: [
                  TextField(
                    controller: _tituloController,
                    decoration: InputDecoration(
                      labelText: "Título del estudio",
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.title),
                    ),
                  ),
                  SizedBox(height: 12),
                  TextField(
                    controller: _descripcionController,
                    decoration: InputDecoration(
                      labelText: "Descripción",
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.description),
                    ),
                  ),
                  SizedBox(height: 12),
                  TextField(
                    controller: _fechaController,
                    decoration: InputDecoration(
                      labelText: "Fecha (YYYY-MM-DD)",
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.date_range),
                    ),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      minimumSize: Size(double.infinity, 48),
                    ),
                    icon: Icon(Icons.update),
                    label: Text("Actualizar"),
                    onPressed: () {
                      if (_tituloController.text.isNotEmpty) {
                        setState(() {
                          estudios[index]["titulo"] = _tituloController.text;
                          estudios[index]["descripcion"] = _descripcionController.text;
                          estudios[index]["fecha"] = _fechaController.text;
                        });
                        Navigator.pop(context); // cierra formulario
                        Navigator.pop(context); // cierra opciones
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Estudio actualizado correctamente")),
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // Confirma y ejecuta la ELIMINACIÓN de un estudio
  void _eliminarEstudio(int index) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text("Eliminar estudio"),
        content: Text("¿Estás seguro de que deseas eliminar '${estudios[index]["titulo"]}'?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text("Cancelar"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
            onPressed: () {
              setState(() {
                estudios.removeAt(index);
              });
              Navigator.pop(ctx);  // cierra dialogo
              Navigator.pop(context); // cierra opciones
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Estudio eliminado")),
              );
            },
            child: Text("Eliminar"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        child: Icon(Icons.add),
        onPressed: _mostrarFormularioAgregar,
      ),
      appBar: AppBar(
        title: Text("Estudios Realizados"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: estudios.length,
        itemBuilder: (BuildContext context, int index) {
          return ListTile(
            title: Text(
              estudios[index]["titulo"],
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              estudios[index]["descripcion"],
              style: TextStyle(fontStyle: FontStyle.italic),
            ),
            trailing: Text(estudios[index]["fecha"]),
            onTap: () {
              showModalBottomSheet(
                context: context,
                builder: (r) {
                  return Scaffold(
                    appBar: AppBar(
                      title: Text(estudios[index]["titulo"]),
                    ),
                    body: Column(
                      children: [
                        Card(
                          color: Colors.blue[100],
                          child: ListTile(
                            title: Text("Actualizar"),
                            leading: Icon(Icons.update),
                            onTap: () => _mostrarFormularioActualizar(index),
                          ),
                        ),
                        Card(
                          color: Colors.red[100],
                          child: ListTile(
                            title: Text("Eliminar"),
                            leading: Icon(Icons.delete),
                            onTap: () => _eliminarEstudio(index),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}

////////////////////////////////////////////////////////////////////////////////////
// DATOS
////////////////////////////////////////////////////////////////////////////////////

final List<Map<String, dynamic>> estudios = [
  {
    'titulo': 'Introducción a la Inteligencia Artificial',
    'fecha': '2024-01-10',
    'descripcion': 'Fundamentos de algoritmos y aprendizaje automático.',
  },
  {
    'titulo': 'Redes de Computadoras',
    'fecha': '2024-02-15',
    'descripcion': 'Modelo OSI, TCP/IP, configuración de redes.',
  },
  {
    'titulo': 'Desarrollo Web Frontend',
    'fecha': '2024-03-05',
    'descripcion': 'HTML, CSS, JavaScript y frameworks como React.',
  },
  {
    'titulo': 'Desarrollo Web Backend',
    'fecha': '2024-04-12',
    'descripcion': 'APIs RESTful con Node.js y bases de datos relacionales.',
  },
  {
    'titulo': 'Ciberseguridad Básica',
    'fecha': '2024-05-01',
    'descripcion': 'Principios de seguridad, cifrado, ataques comunes.',
  },
  {
    'titulo': 'Bases de Datos SQL y NoSQL',
    'fecha': '2024-06-18',
    'descripcion': 'Modelado de datos y consultas en MySQL y MongoDB.',
  },
  {
    'titulo': 'Desarrollo de Apps Móviles con Flutter',
    'fecha': '2024-07-10',
    'descripcion': 'Construcción de apps multiplataforma con Dart.',
  },
  {
    'titulo': 'Machine Learning Avanzado',
    'fecha': '2024-08-22',
    'descripcion': 'Redes neuronales, clasificación, regresión y clustering.',
  },
  {
    'titulo': 'DevOps y Automatización',
    'fecha': '2024-09-05',
    'descripcion': 'CI/CD, Docker, Jenkins y Kubernetes.',
  },
  {
    'titulo': 'Computación en la Nube',
    'fecha': '2024-10-14',
    'descripcion': 'Servicios de AWS, Azure y Google Cloud.',
  },
  {
    'titulo': 'Internet de las Cosas (IoT)',
    'fecha': '2024-11-01',
    'descripcion': 'Dispositivos conectados y protocolos IoT.',
  },
  {
    'titulo': 'Realidad Aumentada y Virtual',
    'fecha': '2024-11-20',
    'descripcion': 'Desarrollo de experiencias inmersivas.',
  },
  {
    'titulo': 'Criptografía y Blockchain',
    'fecha': '2024-12-09',
    'descripcion': 'Tecnologías descentralizadas y contratos inteligentes.',
  },
  {
    'titulo': 'Diseño de Interfaces de Usuario (UI/UX)',
    'fecha': '2025-01-03',
    'descripcion': 'Principios de diseño centrado en el usuario.',
  },
  {
    'titulo': 'Análisis de Datos con Python',
    'fecha': '2025-02-14',
    'descripcion': 'Pandas, NumPy, visualización y limpieza de datos.',
  },
];

final List<Map<String, dynamic>> experiencias = [
  {
    'puesto': 'Desarrollador Flutter',
    'empresa': 'TechSolutions',
    'ubicacion': 'Ciudad de México, México',
    'fechaInicio': '2023-01-10',
    'fechaFin': '2024-06-30',
    'tecnologiaPrincipal': 'Flutter',
    'nivelExperiencia': 'Intermedio',
    'descripcion': 'Desarrollo de aplicaciones móviles multiplataforma para clientes bancarios.',
  },
  {
    'puesto': 'Ingeniero de Datos',
    'empresa': 'DataCorp',
    'ubicacion': 'Bogotá, Colombia',
    'fechaInicio': '2022-04-01',
    'fechaFin': '2023-12-15',
    'tecnologiaPrincipal': 'Python',
    'nivelExperiencia': 'Avanzado',
    'descripcion': 'Automatización de procesos ETL y análisis de datos para inteligencia de negocio.',
  },
  {
    'puesto': 'Administrador de Sistemas',
    'empresa': 'InfraRedes S.A.',
    'ubicacion': 'Santiago, Chile',
    'fechaInicio': '2021-06-01',
    'fechaFin': '2022-03-30',
    'tecnologiaPrincipal': 'Linux',
    'nivelExperiencia': 'Intermedio',
    'descripcion': 'Mantenimiento de servidores, redes internas y políticas de respaldo.',
  },
  {
    'puesto': 'Desarrollador Backend',
    'empresa': 'CodeWorks',
    'ubicacion': 'Buenos Aires, Argentina',
    'fechaInicio': '2020-01-15',
    'fechaFin': '2021-05-20',
    'tecnologiaPrincipal': 'Node.js',
    'nivelExperiencia': 'Junior',
    'descripcion': 'Implementación de APIs REST y conexión con bases de datos SQL.',
  },
  {
    'puesto': 'Especialista en Ciberseguridad',
    'empresa': 'SecureNet',
    'ubicacion': 'Madrid, España',
    'fechaInicio': '2019-08-10',
    'fechaFin': '2020-12-01',
    'tecnologiaPrincipal': 'Wireshark',
    'nivelExperiencia': 'Avanzado',
    'descripcion': 'Auditorías de seguridad, detección de vulnerabilidades y formación a empleados.',
  },
];

final List<Map<String, dynamic>> referencias = [
  {
    'nombre': 'Laura Martínez',
    'cargo': 'Gerente de Proyectos',
    'empresa': 'TechSolutions',
    'telefono': '+52 55 1234 5678',
    'email': 'laura.martinez@techsolutions.com',
    'relacion': 'Supervisora directa',
    'ubicacion': 'Ciudad de México, México',
  },
  {
    'nombre': 'Carlos Gómez',
    'cargo': 'Líder Técnico',
    'empresa': 'DataCorp',
    'telefono': '+57 1 4567 8901',
    'email': 'carlos.gomez@datacorp.co',
    'relacion': 'Compañero de equipo',
    'ubicacion': 'Bogotá, Colombia',
  },
  {
    'nombre': 'María Fernanda Ríos',
    'cargo': 'Directora de Tecnología',
    'empresa': 'InfraRedes S.A.',
    'telefono': '+56 9 8765 4321',
    'email': 'm.rios@infraredes.cl',
    'relacion': 'Jefa de departamento',
    'ubicacion': 'Santiago, Chile',
  },
  {
    'nombre': 'José Antonio Pérez',
    'cargo': 'Scrum Master',
    'empresa': 'CodeWorks',
    'telefono': '+54 11 2233 4455',
    'email': 'jose.perez@codeworks.ar',
    'relacion': 'Mentor de proyecto',
    'ubicacion': 'Buenos Aires, Argentina',
  },
  {
    'nombre': 'Ana Lucía Ortega',
    'cargo': 'Consultora de Ciberseguridad',
    'empresa': 'SecureNet',
    'telefono': '+34 600 123 456',
    'email': 'ana.ortega@securenet.es',
    'relacion': 'Colaboradora externa',
    'ubicacion': 'Madrid, España',
  },
];