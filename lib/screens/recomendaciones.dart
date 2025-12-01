import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:agenda_productiva/providers/contacto_provider.dart';
//import 'package:agenda_productiva/main.dart'; // para usar `notificaciones`

class Recomendaciones extends StatefulWidget {
  final String contactoId;

  const Recomendaciones({super.key, required this.contactoId});

  @override
  State<Recomendaciones> createState() => _RecomendacionesState();
}

class _RecomendacionesState extends State<Recomendaciones> {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ContactoProvider>(context);
    final contacto = provider.getById(widget.contactoId);

    final diasSinContacto =
        DateTime.now().difference(contacto.ultimaInteraccion).inDays;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Acciones sugeridas"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            const Text(
              "Acciones sugeridas",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            // Planificar reunión
            ListTile(
              leading: const Icon(Icons.event, color: Colors.green),
              title: const Text("Planificar reunión"),
              onTap: () async {
                final fecha = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2024),
                  lastDate: DateTime(2030),
                );
                if (fecha == null) return;

                final hora = await showTimePicker(
                  context: context,
                  initialTime: TimeOfDay.now(),
                );
                if (hora == null) return;

                final completa = DateTime(
                  fecha.year,
                  fecha.month,
                  fecha.day,
                  hora.hour,
                  hora.minute,
                );

                provider.actualizarReunion(contacto.id, completa);

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("Reunión guardada: $completa"),
                  ),
                );
              },
            ),

            // Recordatorio de seguimiento
            ListTile(
              leading: const Icon(Icons.notifications, color: Colors.orange),
              title: const Text("Recordatorio de seguimiento"),
              onTap: () async {
                final fecha = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2024),
                  lastDate: DateTime(2030),
                );
                if (fecha == null) return;

                final hora = await showTimePicker(
                  context: context,
                  initialTime: TimeOfDay.now(),
                );
                if (hora == null) return;

                final completa = DateTime(
                  fecha.year,
                  fecha.month,
                  fecha.day,
                  hora.hour,
                  hora.minute,
                );

                provider.actualizarRecordatorio(contacto.id, completa);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Recordatorio creado")),
                );
              },
            ),

            const Divider(height: 30),

            ListTile(
              leading: const Icon(Icons.timer, color: Colors.redAccent),
              title: Text("Días sin contacto: $diasSinContacto"),
            ),
            ListTile(
              leading: const Icon(Icons.star, color: Colors.amber),
              title: Text("Prioridad: ${contacto.productividad}"),
            ),

            const SizedBox(height: 20),

            // Cambiar prioridad
            DropdownButtonFormField<String>(
              value: contacto.productividad,
              decoration: const InputDecoration(
                labelText: "Cambiar prioridad",
                border: OutlineInputBorder(),
              ),
              items: const ["Alta", "Media", "Baja"]
                  .map((e) =>
                      DropdownMenuItem<String>(value: e, child: Text(e)))
                  .toList(),
              onChanged: (v) {
                if (v == null) return;
                provider.actualizarPrioridad(contacto.id, v);
              },
            ),

            const SizedBox(height: 20),

            // Marcar / desmarcar contacto clave
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: const StadiumBorder(),
                backgroundColor:
                    contacto.esClave ? Colors.redAccent : Colors.blueAccent,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                if (contacto.esClave) {
                  provider.desmarcarComoClave(contacto.id);
                } else {
                  provider.marcarComoClave(contacto.id);
                }
                setState(() {});
              },
              child: Text(
                contacto.esClave
                    ? "Desmarcar como contacto clave"
                    : "Marcar como contacto clave",
              ),
            ),
          ],
        ),
      ),
    );
  }
}
