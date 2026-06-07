import 'package:flutter/material.dart';
import 'package:pharma_catalog/data_access_object.dart';
import 'package:pharma_catalog/remedio.dart';
import 'package:pharma_catalog/tela_catalog.dart';

class AddMedicineScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _AddMedicineScreenState();
  }
}

class _AddMedicineScreenState extends State<AddMedicineScreen> {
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

  Future<int> _incluirRemedio(Remedio remedio) async {
    final id = await DataAccessObject.incluirRemedio(remedio);
    _atualizarLista();
    return id;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Adicionar novo remédio"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: SizedBox(
          width: 360,
          child: Card(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nomeController,
                  decoration: InputDecoration(
                    labelText: "Nome",
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 20),
                TextField(
                  controller: descricaoController,
                  decoration: InputDecoration(
                    labelText: "Descrição",
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 20),
                TextField(
                  controller: precoController,
                  decoration: InputDecoration(
                    labelText: "Preço",
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 20),
                TextField(
                  controller: imagemController,
                  decoration: InputDecoration(
                    labelText: "URL da imagem",
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 20),
                FilledButton(
                  onPressed: () {
                    if (nomeController.text.isNotEmpty &&
                        descricaoController.text.isNotEmpty &&
                        precoController.text.isNotEmpty) {
                      double preco =
                          double.tryParse(precoController.text) ?? 0.0;
                      Remedio remedio = Remedio(
                        id: 0,
                        nome: nomeController.text,
                        descricao: descricaoController.text,
                        preco: preco,
                        imagem: imagemController.text,
                      );
                      _incluirRemedio(remedio);
                    }
                    Navigator.push(context,
                    MaterialPageRoute(
                      builder: (context) => TelaCatalog(),
                    )).then((value) => _atualizarLista());
                  },
                  child: Text("Adicionar remédio"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
