import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:agenda_productiva/models/contacto.dart';
import 'package:agenda_productiva/providers/contacto_provider.dart';

class AgregarContacto extends StatefulWidget {
  @override
  State<AgregarContacto> createState() => _AgregarContactoState();
}

class _AgregarContactoState extends State<AgregarContacto> {
  final _formKey = GlobalKey<FormState>();

  String nombre = "";
  String telefono = "";
  String email = "";
  String notas = "";
  String productividad = "Media";
  String color = "Azul";

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ContactoProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Agregar contacto")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                decoration: const InputDecoration(
                  labelText: "Nombre",
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                    v == null || v.isEmpty ? "Campo obligatorio" : null,
                onSaved: (v) => nombre = v!.trim(),
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: "Teléfono",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.phone,
                onSaved: (v) => telefono = v!.trim(),
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: "Email",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.emailAddress,
                onSaved: (v) => email = v!.trim(),
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: "Notas",
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
                onSaved: (v) => notas = v!.trim(),
              ),
              const SizedBox(height: 20),
              DropdownButtonFormField<String>(
                value: productividad,
                decoration: const InputDecoration(
                  labelText: "Productividad",
                  border: OutlineInputBorder(),
                ),
                items: const ["Alta", "Media", "Baja"]
                    .map((e) =>
                        DropdownMenuItem<String>(value: e, child: Text(e)))
                    .toList(),
                onChanged: (v) => setState(() => productividad = v!),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: color,
                decoration: const InputDecoration(
                  labelText: "Color etiqueta",
                  border: OutlineInputBorder(),
                ),
                items: const ["Rojo", "Azul", "Verde", "Amarillo"]
                    .map((e) =>
                        DropdownMenuItem<String>(value: e, child: Text(e)))
                    .toList(),
                onChanged: (v) => setState(() => color = v!),
              ),
              const SizedBox(height: 28),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: const StadiumBorder(),
                ),
                onPressed: () {
                  if (!_formKey.currentState!.validate()) return;
                  _formKey.currentState!.save();

                  final nuevo = Contacto(
                    id: provider.generarId(),
                    nombre: nombre,
                    telefono: telefono,
                    email: email,
                    notas: notas,
                    productividad: productividad,
                    colorEtiqueta: color,
                    ultimaInteraccion: DateTime.now(),
                  );

                  provider.agregarContacto(nuevo);

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Contacto agregado")),
                  );

                  Navigator.pop(context);
                },
                child: const Text("Guardar"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
