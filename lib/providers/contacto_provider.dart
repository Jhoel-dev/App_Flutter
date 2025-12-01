import 'package:flutter/material.dart';
import '../models/contacto.dart';

class ContactoProvider with ChangeNotifier {
  final List<Contacto> _contactos = [
    Contacto(
      id: "1",
      nombre: "Juan Pérez",
      telefono: "78965412",
      email: "juan@gmail.com",
      notas: "Cliente importante",
      productividad: "Alta",
      colorEtiqueta: "Rojo",
      ultimaInteraccion: DateTime.now().subtract(Duration(days: 5)),
    ),
  ];

  List<Contacto> get contactos => _contactos;

  List<Contacto> get contactosClave =>
      _contactos.where((c) => c.esClave).toList();

  Contacto getById(String id) =>
      _contactos.firstWhere((c) => c.id == id);

  void agregarContacto(Contacto c) {
    _contactos.add(c);
    notifyListeners();
  }

  void eliminarContacto(String id) {
    _contactos.removeWhere((c) => c.id == id);
    notifyListeners();
  }

  void marcarComoClave(String id) {
    getById(id).esClave = true;
    notifyListeners();
  }

  void desmarcarComoClave(String id) {
    getById(id).esClave = false;
    notifyListeners();
  }

  void actualizarContacto(String id,
      {String? nombre, String? telefono, String? email, String? notas}) {
    final c = getById(id);

    if (nombre != null) c.nombre = nombre;
    if (telefono != null) c.telefono = telefono;
    if (email != null) c.email = email;
    if (notas != null) c.notas = notas;

    notifyListeners();
  }

  void actualizarUltimaInteraccion(String id) {
    getById(id).ultimaInteraccion = DateTime.now();
    notifyListeners();
  }

  void actualizarReunion(String id, DateTime fecha) {
    getById(id).proximaReunion = fecha;
    notifyListeners();
  }

  void actualizarRecordatorio(String id, DateTime fecha) {
    getById(id).proximoRecordatorio = fecha;
    notifyListeners();
  }

  void actualizarPrioridad(String id, String prioridad) {
    getById(id).productividad = prioridad;
    notifyListeners();
  }

  String generarId() {
    return DateTime.now().millisecondsSinceEpoch.toString();
  }
}
