import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:agenda_productiva/providers/contacto_provider.dart';
import 'package:agenda_productiva/screens/agregar_contacto.dart';
import 'package:agenda_productiva/widgets/contacto_card.dart';

class ListaContactos extends StatefulWidget {
  @override
  State<ListaContactos> createState() => _ListaContactosState();
}

class _ListaContactosState extends State<ListaContactos> {
  bool verClave = false;

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ContactoProvider>(context);
    final lista = verClave ? provider.contactosClave : provider.contactos;

    return Scaffold(
      appBar: AppBar(
        title: Text("Agenda Productiva"),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blueAccent,
        child: Icon(Icons.add, color: Colors.white),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AgregarContacto()),
          );
        },
      ),

      body: Column(
        children: [
          SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () => setState(() => verClave = true),
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      verClave ? Colors.blueAccent : Colors.grey.shade300,
                ),
                child: Text("Clave"),
              ),
              SizedBox(width: 20),
              ElevatedButton(
                onPressed: () => setState(() => verClave = false),
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      !verClave ? Colors.blueAccent : Colors.grey.shade300,
                ),
                child: Text("Todos"),
              ),
            ],
          ),

          SizedBox(height: 20),

          Expanded(
            child: lista.isEmpty
                ? Center(child: Text("Sin contactos disponibles"))
                : ListView.builder(
                    itemCount: lista.length,
                    itemBuilder: (_, i) => ContactoCard(contacto: lista[i]),
                  ),
          ),
        ],
      ),
    );
  }
}
