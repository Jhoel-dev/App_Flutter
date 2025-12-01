class Contacto {
  final String id;
  String nombre;
  String telefono;
  String email;
  String notas;
  String productividad;
  String colorEtiqueta;
  bool esClave;

  DateTime ultimaInteraccion;
  DateTime? proximaReunion;
  DateTime? proximoRecordatorio;

  Contacto({
    required this.id,
    required this.nombre,
    required this.telefono,
    required this.email,
    required this.notas,
    required this.productividad,
    required this.colorEtiqueta,
    required this.ultimaInteraccion,
    this.esClave = false,
    this.proximaReunion,
    this.proximoRecordatorio,
  });
}
