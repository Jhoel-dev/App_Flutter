import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// IMPORTACIONES CORRECTAS USANDO EL NOMBRE DEL PROYECTO
import 'package:agenda_productiva/providers/contacto_provider.dart';
import 'package:agenda_productiva/screens/lista_contactos.dart';

// Notificaciones locales
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

final FlutterLocalNotificationsPlugin notificaciones =
    FlutterLocalNotificationsPlugin();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  const android = AndroidInitializationSettings('@mipmap/ic_launcher');
  const initSettings = InitializationSettings(android: android);

  await notificaciones.initialize(initSettings);

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ContactoProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: "Agenda Productiva",
        theme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: Colors.blueAccent,
          brightness: Brightness.light,
        ),
        home: ListaContactos(),
      ),
    );
  }
}
