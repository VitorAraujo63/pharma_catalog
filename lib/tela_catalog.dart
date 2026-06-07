import 'package:flutter/material.dart';
import 'package:pharma_catalog/add_medicine_screen.dart';
import 'package:pharma_catalog/catalog_menu.dart';
import 'package:animations/animations.dart';


class TelaCatalog extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
              ),
              child: Text(
                "Pharma Catalog",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                ),
              ),
            ),
            ListTile(
              leading: Icon(Icons.home),
              title: Text("Home"),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            OpenContainer(
              onClosed: (_) {},
              transitionDuration: const Duration(milliseconds: 450),
              closedElevation: 0,
              closedColor: Colors.transparent,
              closedShape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.zero,
              ),
              closedBuilder: (context, openContainer) => ListTile(
                leading: const Icon(Icons.medical_services),
                title: const Text("Add Medicine"),
                onTap: () {

                  Navigator.pop(context);
                  openContainer();        
                },
              ),
              openBuilder: (context, _) => AddMedicineScreen(),
            ),
          ],
        ),
      ),
      appBar: AppBar(
        title: Text("Pharma Catalog"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: CatalogMenu(),
    );
  }

}