import 'package:flutter/material.dart';
import '../models/contacto.dart';
import 'package:agenda_productiva/screens/detalle_contacto.dart';

class ContactoCard extends StatelessWidget {
  final Contacto contacto;

  ContactoCard({required this.contacto});

  Color getColor() {
    switch (contacto.productividad) {
      case "Alta": return Colors.redAccent;
      case "Media": return Colors.amber;
      case "Baja": return Colors.green;
      default: return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        contentPadding: EdgeInsets.all(16),
        leading: CircleAvatar(
          radius: 28,
          backgroundColor: getColor().withOpacity(0.2),
          child: Icon(Icons.person, color: getColor(), size: 30),
        ),
        title: Text(contacto.nombre,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        subtitle: Text("Productividad: ${contacto.productividad}"),
        trailing: Icon(Icons.arrow_forward_ios, size: 18),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => DetalleContacto(contactoId: contacto.id),
            ),
          );
        },
      ),
    );
  }
}
