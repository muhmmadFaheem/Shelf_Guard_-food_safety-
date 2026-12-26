import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shelf_guard_app/controllers/scan_controller.dart';
import 'package:shelf_guard_app/views/home_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ScanController()),
      ],
    child : MaterialApp(
      title: 'Shelf Guard',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(       
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const HomeView(),
    )
    );
  }
}
