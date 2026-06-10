import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:pharma_catalog/data_access_object.dart';
import 'package:pharma_catalog/remedio.dart';
import 'package:pharma_catalog/remedio_detail_screen.dart';


class CatalogMenu extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _CatalogMenuState();
  }
}

class _CatalogMenuState extends State<CatalogMenu> {
  List<Remedio> _remedios = [];

  void _atualizarLista() async {
    final remedios = await DataAccessObject.listarRemedios();
    setState(() {
      _remedios = remedios;
    });
  }

  @override
  void initState() {
    super.initState();
    _atualizarLista();
  }

  Widget build(BuildContext context) {
    return Column(
      children: [ ListView.builder(
        shrinkWrap: true,
        itemCount: _remedios.length,
        itemBuilder: (context, index) {
          final remedio = _remedios[index];
          return OpenContainer(
            onClosed: (_) => _atualizarLista(),
            transitionDuration: const Duration(milliseconds: 450),
            closedElevation: 0,
            closedShape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.zero,
            ),
            closedBuilder: (context, openContainer) => ListTile(
              leading: Image.network(remedio.imagem, width: 40, height: 40, fit: BoxFit.cover),
              title: Text(remedio.nome),
              subtitle: Text(remedio.descricao),
              trailing: Text(
                "R\$ ${remedio.preco.toStringAsFixed(2)}",
                style: TextStyle(
                  color: Theme.of(context).colorScheme.secondary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onTap: openContainer,
            ),
            openBuilder: (context, _) =>
                RemedioDetailScreen(remedio: remedio),
          );
        },
      )
      ],
    );
  }
}
