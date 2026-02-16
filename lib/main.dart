import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PantallaPrincipal(),
    );
  }
}

class PantallaPrincipal extends StatefulWidget {
  @override
  _PantallaPrincipalState createState() => _PantallaPrincipalState();
}

class _PantallaPrincipalState extends State<PantallaPrincipal> {

  List<String> historial = [];
  String? proximaCita = "20 Feb 2026 - 9:00 AM";
  String nombreUsuario = "Daniel";

  int _indiceSeleccionado = 0;

  void agendarCita(String fecha) {
    setState(() {
      proximaCita = fecha;
    });
  }

  void cancelarCita() {
    if (proximaCita != null) {
      setState(() {
        historial.add(proximaCita!);
        proximaCita = null;
      });
    }
  }

  void cambiarCita() {
    if (proximaCita != null) {
      setState(() {
        proximaCita = "25 Feb 2026 - 11:00 AM";
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    List<Widget> pantallas = [
      inicioScreen(),
      historialScreen(),
      perfilScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text("Citas Médicas"),
      ),
      body: pantallas[_indiceSeleccionado],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _indiceSeleccionado,
        onTap: (index) {
          setState(() {
            _indiceSeleccionado = index;
          });
        },
        items: [
          BottomNavigationBarItem(
              icon: Icon(Icons.home), label: "Inicio"),
          BottomNavigationBarItem(
              icon: Icon(Icons.history), label: "Historial"),
          BottomNavigationBarItem(
              icon: Icon(Icons.person), label: "Perfil"),
        ],
      ),
    );
  }

  Widget inicioScreen() {
    return Column(
      children: [

        Container(
          margin: EdgeInsets.all(15),
          padding: EdgeInsets.all(15),
          width: double.infinity,
          color: Colors.blue[100],
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Text("Bienvenido $nombreUsuario",
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold)),

              SizedBox(height: 10),

              Text("Próxima Cita:"),

              SizedBox(height: 5),

              Text(
                proximaCita ?? "No tienes citas agendadas",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 10),

              Row(
                mainAxisAlignment:
                MainAxisAlignment.spaceEvenly,
                children: [

                  ElevatedButton(
                    onPressed: proximaCita != null
                        ? cambiarCita
                        : null,
                    child: Text("Cambiar"),
                  ),

                  ElevatedButton(
                    onPressed: proximaCita != null
                        ? cancelarCita
                        : null,
                    child: Text("Cancelar"),
                  ),
                ],
              ),
            ],
          ),
        ),

        Expanded(
          child: GridView.count(
            crossAxisCount: 2,
            padding: EdgeInsets.all(15),
            crossAxisSpacing: 15,
            mainAxisSpacing: 15,
            children: [

              opcion(Icons.add, "Nueva Cita", () {
                agendarCita("30 Feb 2026 - 8:00 AM");
              }),

              opcion(Icons.notifications, "Notificaciones", () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Sin nuevas notificaciones")),
                );
              }),

            ],
          ),
        ),
      ],
    );
  }

  Widget historialScreen() {
    return ListView.builder(
      itemCount: historial.length,
      itemBuilder: (context, index) {
        return ListTile(
          leading: Icon(Icons.calendar_today),
          title: Text(historial[index]),
        );
      },
    );
  }

  Widget perfilScreen() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Text("Nombre: $nombreUsuario",
              style: TextStyle(fontSize: 18)),

          SizedBox(height: 15),

          ElevatedButton(
            onPressed: () {
              setState(() {
                nombreUsuario = "Usuario Editado";
              });
            },
            child: Text("Editar Nombre"),
          ),
        ],
      ),
    );
  }

  Widget opcion(IconData icono, String texto, VoidCallback accion) {
    return Container(
      color: Colors.blue[50],
      child: InkWell(
        onTap: accion,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icono, size: 40),
            SizedBox(height: 10),
            Text(texto),
          ],
        ),
      ),
    );
  }
}

