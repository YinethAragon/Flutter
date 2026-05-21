import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: RankingAcademico(),
    );
  }
}

// EJERCICIO 1
class Bienvenida   extends StatelessWidget {
  const Bienvenida   ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Aprende Fácil "),
        backgroundColor: const Color.fromARGB(255, 204, 242, 251),
      ),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          // Icono principal
          const Icon(
            Icons.school,
            size: 100,
            color: Color.fromARGB(255, 252, 177, 231),
          ),

          const SizedBox(height: 20),

          // Mensaje bienvenida
          const Text(
            "¡Bienvenido!",
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          // Descripción
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              "Aprende programación, matemáticas y diseño de una forma sencilla.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),
          ),

          const SizedBox(height: 30),

          // Tarjetas
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [

              tarjeta(
                Icons.code,
                "Programación",
                const Color.fromARGB(255, 246, 212, 161),
              ),

              tarjeta(
                Icons.calculate,
                "Matemáticas",
                const Color.fromARGB(255, 182, 241, 184),
              ),

              tarjeta(
                Icons.design_services,
                "Diseño",
                const Color.fromARGB(255, 235, 184, 244),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget tarjeta(IconData icono, String titulo, Color color) {
    return Card(
      color: color,
      child: SizedBox(
        width: 100,
        height: 120,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Icon(
              icono,
              size: 40,
              color: const Color.fromARGB(255, 255, 255, 255),
            ),

             SizedBox(height: 10),

            Text(
              titulo,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color.fromARGB(255, 255, 255, 255),
                fontWeight: FontWeight.bold,
              ),
            )
          ],
        ),
      ),
    );
  }
}

// EJERCICIO 2
class Agenda extends StatelessWidget {
  const Agenda ({super.key});

  final List<String> temas = const [
    "Flutter",
    "Dart",
    "Widgets",
    "Text",
    "Row",
    "Column",
    "Container",
    "iconos",
    "State Management",
    "Animations",
  ];



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Agenda del Día"),
        backgroundColor: const Color.fromARGB(255, 204, 242, 251),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [

            actividad(Icons.login, "7:00 a.m.", "Ingreso al ambiente"),
            actividad(Icons.menu_book, "8:00 a.m.", "Explicación del tema"),
            actividad(Icons.computer, "10:00 a.m.", "Receso"),
            actividad(Icons.restaurant, "12:00 p.m.", "Almuerzo"),
            actividad(Icons.assignment, "2:00 p.m.", "Realizar trabajos"),
            actividad(Icons.assignment_add, "6:00 p.m.", "Entrega de evidencia"),
            actividad(Icons.home, "7:00 p.m.", "Salir del ambiente"),
          ],
        ),
      ),
    );
  }

  Widget actividad(IconData icono, String hora, String texto) {
    return Card(
      margin: const EdgeInsets.all(10),
      child: ListTile(
        leading: Icon(icono, color: const Color.fromARGB(255, 33, 219, 243)),
        title: Text(hora),
        subtitle: Text(texto),
      ),
    );
  }
}


//EJERCICIO 3
class Normas extends StatelessWidget {
  const Normas({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Normas del Ambiente"),
        backgroundColor: const Color.fromARGB(255, 232, 246, 172),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [

             Text(
                "Normas básicas de convivencia",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                
                ),
              ),
              SizedBox(height: 10),
            Text(
              "Normas establecidas para el aprendiz.",
              style: TextStyle(fontSize: 16, color: const Color.fromARGB(255, 35, 35, 36)),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 10),
            
            Card(
              child: ListTile(
                leading: const Icon(Icons.access_time, color: Colors.blue),
                title: const Text("Puntualidad"),
                subtitle: const Text("Llegar a tiempo a clase"),
              ),
            ),
            
            SizedBox(height: 10),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.no_food, color: Colors.orange),
                  title: const Text("Prohibido comer"),
                  subtitle: const Text("Mantener el espacio limpio"),
                ),
              ),
              
              SizedBox(height: 10),
            Card(
              child: ListTile(
                leading: const Icon(Icons.mic_off, color: Colors.red),
                title: const Text("Silencio"),
                subtitle: const Text("Mantener el ambiente tranquilo"),
              ),
            ),  
            
            SizedBox(height: 10,),
            Card(
              child: ListTile(
                leading: const Icon(Icons.devices, color: Colors.green),
                title: const Text("Uso responsable de dispositivos"),
                subtitle: const Text("Utilizar solo para actividades académicas"),
              ),
            ),
             
             SizedBox(height: 10,),
              Container(
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.all(20),
              color: const Color.fromARGB(255, 232, 246, 172),
              child: const Text(
                "Compromiso del aprendiz: cumplir las normas y respetar el ambiente.",),
            )

          ],
        ),
      ),
    );
  }
}
  

// EJERCICIO 4
class CompraVirtual extends StatelessWidget {
  const CompraVirtual({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: const Color(0xFFFFF7F5),

      appBar: AppBar(
        title: Text(
          "Resumen de Compra",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        centerTitle: true,
        backgroundColor: Color(0xFFFFC1CC),
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            // Nombre tienda
            Container(
              padding: EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Color(0xFFFFE5EC),
                borderRadius: BorderRadius.circular(20),
              ),

              child: Row(
                children: [

                  Icon(
                    Icons.shopping_bag,
                    color: Colors.pink,
                    size: 35,
                  ),

                  SizedBox(width: 15),

                   Text(
                    "Fashion Store",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.pink,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 25),

            // Productos
            Card(
              margin: EdgeInsets.only(bottom: 15),
              color: Color(0xFFFFD6E0),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: ListTile(
                leading: Icon(
                  Icons.checkroom,
                  color: Colors.black54,
                  size: 35,
                ),
                title: Text(
                  "Camiseta",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                trailing: Text(
                  "\$25.000",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            Card(
              margin: EdgeInsets.only(bottom: 15),
              color: Color(0xFFD6F6FF),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: ListTile(
                leading: Icon(
                  Icons.face,
                  color: Colors.black54,
                  size: 35,
                ),
                title: Text(
                  "Pantalón",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                trailing: Text(
                  "\$80.000",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            Card(
              margin: EdgeInsets.only(bottom: 15),
              color: Color(0xFFE4D7FF),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: ListTile(
                leading: Icon(
                  Icons.shopping_bag,
                  color: Colors.black54,
                  size: 35,
                ),
                title: Text(
                  "Zapatos",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                trailing: Text(
                  "\$120.000",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            SizedBox(height: 25),

            // Resumen
            Container(
              padding: EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Color(0xFFFFF0D9),
                borderRadius: BorderRadius.circular(20),

                
              ),

              child: Column(
                children: [

                  Card(
                    child: ListTile(
                      leading: Icon(
                        Icons.subdirectory_arrow_right,
                        color: Colors.black54,
                        size: 35, 
                      ),
                      
                      title: Text(
                        "Subtotal",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      trailing: Text(
                        "\$225.000",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 30),

            // Mensaje final
            Card(
              elevation: 5,
              color: Color(0xFFD9FFD6),

              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),

              child: Padding(
                padding: EdgeInsets.all(20),

                child: Row(
                  children: [

                    Icon(
                      Icons.verified,
                      color: Colors.green,
                      size: 35,
                    ),

                    SizedBox(width: 15),

                    Expanded(
                      child: Text(
                        "Compra lista para confirmar",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
          
      );
}
}


// EJERCICIO 5
class SeguridadDigital extends StatelessWidget {

  const SeguridadDigital({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Color(0xFFF8F5FF),

      appBar: AppBar(
        title: Text("Seguridad Digital"),
        centerTitle: true,
        backgroundColor: Color(0xFFDCC6FF),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(15),

          child: Column(
            children: [

              Icon(
                Icons.security,
                size: 90,
                color: Colors.deepPurple,
              ),

              SizedBox(height: 10),

              Text(
                "Consejos para proteger tu información.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18),
              ),

              SizedBox(height: 20),

              // Cards
              Card(
                color: Colors.pink.shade100,

                child: ListTile(
                  leading: Icon(Icons.phone_android),
                  title: Text(
                    "Mantener actualizado el celular",
                  ),
                ),
              ),

              Card(
                color: Colors.blue.shade100,

                child: ListTile(
                  leading: Icon(Icons.visibility_off),
                  title: Text(
                    "Evitar publicar información privada",
                  ),
                ),
              ),

              Card(
                color: Colors.purple.shade100,

                child: ListTile(
                  leading: Icon(Icons.wifi_off),
                  title: Text(
                    "No conectarse a redes desconocidas",
                  ),
                ),
              ),

              Card(
                color: Colors.orange.shade100,

                child: ListTile(
                  leading: Icon(Icons.person),
                  title: Text(
                    "Aceptar solo personas conocidas",
                  ),
                ),
              ),

              Card(
                color: Colors.green.shade100,

                child: ListTile(
                  leading: Icon(Icons.backup),
                  title: Text(
                    "Realizar copias de seguridad",
                  ),
                ),
              ),

              Card(
                color: Colors.teal.shade100,

                child: ListTile(
                  leading: Icon(Icons.email),
                  title: Text(
                    "No abrir correos sospechosos",
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


//EJERCICIO 6
class RankingAcademico extends StatelessWidget {
  const RankingAcademico({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Color(0xFFFFF7FC),

      appBar: AppBar(
        title: Text("Ranking Académico"),
        centerTitle: true,
        backgroundColor: Color(0xFFFFC1E3),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(15),

          child: Column(
            children: [

              Card(
                color: Colors.amber.shade100,

                child: ListTile(
                  leading: Icon(Icons.emoji_events),
                  title: Text("1. Laura"),
                  subtitle: Text("Excelente participación"),
                  trailing: Text("95 puntos"),
                ),
              ),

              Card(
                color: Colors.blue.shade100,

                child: ListTile(
                  leading: Icon(Icons.emoji_events),
                  title: Text("2. Camilo"),
                  subtitle: Text("Muy buen trabajo"),
                  trailing: Text("90 puntos"),
                ),
              ),

              Card(
                color: Colors.purple.shade100,

                child: ListTile(
                  leading: Icon(Icons.emoji_events),
                  title: Text("3. Sofía"),
                  subtitle: Text("Buen desempeño"),
                  trailing: Text("86 puntos"),
                ),
              ),

              Card(
                color: Colors.green.shade100,

                child: ListTile(
                  leading: Icon(Icons.emoji_events),
                  title: Text("4. Daniel"),
                  subtitle: Text("Sigue mejorando"),
                  trailing: Text("82 puntos"),
                ),
              ),

              Card(
                color: Colors.orange.shade100,

                child: ListTile(
                  leading: Icon(Icons.emoji_events),
                  title: Text("5. Valentina"),
                  subtitle: Text("Buen esfuerzo"),
                  trailing: Text("80 puntos"),
                ),
              ),

              Card(
                color: Colors.pink.shade100,

                child: ListTile(
                  leading: Icon(Icons.emoji_events),
                  title: Text("6. Juan"),
                  subtitle: Text("Participación constante"),
                  trailing: Text("78 puntos"),
                ),
              ),

              Card(
                color: Colors.teal.shade100,

                child: ListTile(
                  leading: Icon(Icons.emoji_events),
                  title: Text("7. María"),
                  subtitle: Text("Muy responsable"),
                  trailing: Text("75 puntos"),
                ),
              ),

              Card(
                color: Colors.cyan.shade100,

                child: ListTile(
                  leading: Icon(Icons.emoji_events),
                  title: Text("8. Andrés"),
                  subtitle: Text("Puede mejorar"),
                  trailing: Text("70 puntos"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}