import 'package:flutter/material.dart';
import 'package:pharma_catalog/tela_catalog.dart';

class CatalogApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Pharma Catalog",
      theme: ThemeData.from(
        colorScheme: .fromSeed(seedColor: Colors.blueAccent.shade400),
      ),
      home: TelaCatalog(),
    );
  }
}
