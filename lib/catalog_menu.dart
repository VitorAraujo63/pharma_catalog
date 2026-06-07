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

  var nomeController = TextEditingController();
  var descricaoController = TextEditingController();
  var precoController = TextEditingController();
  var imagemController = TextEditingController();

  void _atualizarLista() async {
    final remedios = await DataAccessObject.listarRemedios();
    setState(() {
      _remedios = remedios;
    });
  }

  Future<bool> _excluirRemedio(Remedio remedio) async {
    final resultado = await DataAccessObject.excluirRemedio(remedio);
    _atualizarLista();
    return resultado;
  }

  Future<int> _incluirRemedio(Remedio remedio) async {
    final id = await DataAccessObject.incluirRemedio(remedio);
    _atualizarLista();
    return id;
  }

  Future<int> _alterarRemedio(Remedio remedio) async {
    final id = await DataAccessObject.alterarRemedio(remedio);
    _atualizarLista();
    return id;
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
