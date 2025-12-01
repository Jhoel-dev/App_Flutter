import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:agenda_productiva/providers/contacto_provider.dart';
import 'package:agenda_productiva/screens/recomendaciones.dart';

class DetalleContacto extends StatefulWidget {
  final String contactoId;

  const DetalleContacto({super.key, required this.contactoId});

  @override
  State<DetalleContacto> createState() => _DetalleContactoState();
}

class _DetalleContactoState extends State<DetalleContacto> {
  late TextEditingController nombreCtrl;
  late TextEditingController telefonoCtrl;
  late TextEditingController emailCtrl;
  late TextEditingController notasCtrl;

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<ContactoProvider>(context, listen: false);
    final c = provider.getById(widget.contactoId);

    nombreCtrl = TextEditingController(text: c.nombre);
    telefonoCtrl = TextEditingController(text: c.telefono);
    emailCtrl = TextEditingController(text: c.email);
    notasCtrl = TextEditingController(text: c.notas);
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ContactoProvider>(context);
    final contacto = provider.getById(widget.contactoId);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Detalle del contacto"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            TextField(
              controller: nombreCtrl,
              decoration: const InputDecoration(
                labelText: "Nombre",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: telefonoCtrl,
              decoration: const InputDecoration(
                labelText: "Teléfono",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: emailCtrl,
              decoration: const InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: notasCtrl,
              decoration: const InputDecoration(
                labelText: "Notas",
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              icon: const Icon(Icons.save),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: const StadiumBorder(),
              ),
              onPressed: () {
                provider.actualizarContacto(
                  contacto.id,
                  nombre: nombreCtrl.text,
                  telefono: telefonoCtrl.text,
                  email: emailCtrl.text,
                  notas: notasCtrl.text,
                );
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Contacto actualizado")),
                );
              },
              label: const Text("Guardar cambios"),
            ),
            const SizedBox(height: 14),
            ElevatedButton.icon(
              icon: const Icon(Icons.lightbulb),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: const StadiumBorder(),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        Recomendaciones(contactoId: contacto.id),
                  ),
                );
              },
              label: const Text("Ver recomendaciones"),
            ),
            const SizedBox(height: 14),
            ElevatedButton.icon(
              icon: const Icon(Icons.delete),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: const StadiumBorder(),
              ),
              onPressed: () {
                provider.eliminarContacto(contacto.id);
                Navigator.pop(context);
              },
              label: const Text("Eliminar contacto"),
            ),
          ],
        ),
      ),
    );
  }
}
